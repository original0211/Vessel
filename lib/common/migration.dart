import 'package:kfusion/database/database.dart';
import 'package:kfusion/models/models.dart';

import 'constant.dart';
import 'preferences.dart';
import 'task.dart';

typedef MigrationTransform =
    Future<MigrationData> Function(Map<String, Object?> configMap);

abstract interface class MigrationStore {
  /// False when the backing store could not be opened at all, as opposed to a
  /// store that opened but holds nothing.
  Future<bool> get isAvailable;

  Future<Map<String, Object?>?> getConfigMap();

  Future<int> getVersion();

  Future<Map<String, Object?>?> getClashConfigMap();

  Future<void> restore(MigrationData data);

  Future<bool> saveConfig(Config config);

  Future<void> clearClashConfig();

  Future<void> setVersion(int version);

  Future<int> getUpgradeVersion();

  Future<void> setUpgradeVersion(int version);
}

class _AppMigrationStore implements MigrationStore {
  const _AppMigrationStore();

  @override
  Future<bool> get isAvailable => preferences.isInit;

  @override
  Future<Map<String, Object?>?> getConfigMap() => preferences.getConfigMap();

  @override
  Future<int> getVersion() => preferences.getVersion();

  @override
  Future<Map<String, Object?>?> getClashConfigMap() =>
      preferences.getClashConfigMap();

  @override
  Future<void> restore(MigrationData data) {
    return database.restore(data.profiles, clashProviders: data.clashProviders);
  }

  @override
  Future<bool> saveConfig(Config config) => preferences.saveConfig(config);

  @override
  Future<void> clearClashConfig() => preferences.clearClashConfig();

  @override
  Future<void> setVersion(int version) => preferences.setVersion(version);

  @override
  Future<int> getUpgradeVersion() => preferences.getUpgradeVersion();

  @override
  Future<void> setUpgradeVersion(int version) =>
      preferences.setUpgradeVersion(version);
}

class Migration {
  final MigrationStore _store;
  final MigrationTransform _migrateV0;

  Migration({required MigrationStore store, MigrationTransform? migrateV0})
    : _store = store,
      _migrateV0 = migrateV0 ?? oldToNowTask;

  static const currentVersion = 1;

  /// One-off setting changes for upgrades, apart from [currentVersion], which
  /// backups carry and an older app refuses when it is newer than its own.
  static const upgradeVersion = 5;

  static const Map<int, Config Function(Config config)> _upgrades = {
    1: _retireThemeColors,
    2: _keepGlassLook,
    3: _resetPorts,
    4: _renameLegacyTunDevice,
    5: _captureLogsByDefault,
  };

  Future<Config> run() async {
    final configMap = await _store.getConfigMap();
    final config = await _migrate(configMap);
    return _upgrade(config, installed: configMap != null);
  }

  Future<Config> _upgrade(Config config, {required bool installed}) async {
    final from = await _store.getUpgradeVersion();
    if (from >= upgradeVersion) {
      return config;
    }
    var upgraded = config;
    if (installed) {
      for (var version = from + 1; version <= upgradeVersion; version++) {
        upgraded = _upgrades[version]!(upgraded);
      }
    }
    if (upgraded != config && !await _store.saveConfig(upgraded)) {
      return config;
    }
    await _store.setUpgradeVersion(upgradeVersion);
    return upgraded;
  }

  Future<Config> _migrate(Map<String, Object?>? configMap) async {
    var oldVersion = await _store.getVersion();
    Config? config;
    if (oldVersion > currentVersion) {
      throw StateError(
        'Local data version $oldVersion is newer than $currentVersion.',
      );
    }
    if (oldVersion == currentVersion) {
      if (configMap != null && _isV0(configMap)) {
        try {
          config = Config.strictFromJson(configMap);
        } catch (_) {
          oldVersion = 0;
        }
      } else {
        config = Config.realFromJson(configMap);
      }
      if (config != null) {
        // A stored WebDAV segment is credential residue once the feature is
        // gone; rewriting the parsed config drops it from the store.
        if (_hasStoredDavSettings(configMap) &&
            !await _store.saveConfig(config)) {
          throw StateError('Failed to clear the stored WebDAV settings');
        }
        return config;
      }
    }

    MigrationData data = MigrationData(configMap: configMap);
    var shouldClearClashConfig = false;
    if (oldVersion == 0) {
      final clashConfigMap = await _store.getClashConfigMap();
      if (_isV0(configMap) && configMap != null) {
        final legacyConfigMap = Map<String, Object?>.from(configMap);
        if (clashConfigMap != null) {
          legacyConfigMap['patchClashConfig'] = clashConfigMap;
          shouldClearClashConfig = true;
        }
        data = await _migrateV0(legacyConfigMap);
      } else if (clashConfigMap != null) {
        final currentConfigMap = Map<String, Object?>.from(
          configMap ?? const {},
        );
        currentConfigMap.putIfAbsent('patchClashConfig', () => clashConfigMap);
        data = MigrationData(configMap: currentConfigMap);
        shouldClearClashConfig = true;
      }
    }

    config = Config.realFromJson(data.configMap);
    await _store.restore(data);
    if (!await _store.saveConfig(config)) {
      // An unopenable store is reported later by the corrupt-cache dialog,
      // which offers a reset; failing here would hide that path.
      if (await _store.isAvailable) {
        throw StateError('Failed to save migrated preferences');
      }
      return config;
    }
    if (shouldClearClashConfig) {
      await _store.clearClashConfig();
    }
    await _store.setVersion(currentVersion);
    return config;
  }
}

// Theme colors are no longer settings: stored values fall away when the
// config is parsed, so the reset this step once did has nothing left to do.
Config _retireThemeColors(Config config) => config;

// The ultra tier this step once moved the standard glass onto has itself
// retired: a stored ultra value falls back to standard when the config is
// parsed, so the move has nothing left to do.
Config _keepGlassLook(Config config) => config;

// Ports are fixed at their defaults now that the port form is gone; values a
// stored config changed come back to the defaults on upgrade.
Config _resetPorts(Config config) => config.copyWith(
  patchClashConfig: config.patchClashConfig.copyWith(
    mixedPort: defaultMixedPort,
    port: 0,
    socksPort: 0,
    redirPort: 0,
    tproxyPort: 0,
  ),
);

Config _renameLegacyTunDevice(Config config) {
  final tun = config.patchClashConfig.tun;
  if (tun.device != _legacyTunDevice) {
    return config;
  }
  return config.copyWith(
    patchClashConfig: config.patchClashConfig.copyWith(
      tun: tun.copyWith(device: appName),
    ),
  );
}

const _legacyTunDevice = 'KFusion';

// Log capture is on by default so a failure leaves a trace without the
// user having to reproduce it with logging enabled; the stored false
// mostly records the old default, not a choice. Turning it off after
// this upgrade stays off.
Config _captureLogsByDefault(Config config) => config.copyWith(
  appSettingProps: config.appSettingProps.copyWith(openLogs: true),
);

bool _isV0(Map<String, Object?>? configMap) =>
    configMap?['proxiesStyle'] != null;

bool _hasStoredDavSettings(Map<String, Object?>? configMap) {
  return configMap?['davProps'] != null || configMap?['dav'] != null;
}

final migration = Migration(store: const _AppMigrationStore());
