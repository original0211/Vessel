import 'package:flutter/services.dart';
import 'package:kfusion/common/common.dart';

// The channel prefix follows the native package name, as on the Kotlin side.
const singBoxChannelName = 'com.follow.clash/singbox';

class SingBoxStopReport {
  const SingBoxStopReport({required this.stopped, required this.ledger});

  final bool stopped;

  /// Ledger snapshot as `state=<STATE> pid=<pid>`; diagnostic only.
  final String ledger;
}

class SingBoxService {
  SingBoxService({MethodChannel? channel})
    : _channel = channel ?? const MethodChannel(singBoxChannelName);

  final MethodChannel _channel;

  // An empty string means success; anything else is the failure message.
  Future<String> start(String configPath) async {
    final result = await _channel.invokeMethod<String>('start', {
      'configPath': configPath,
    });
    return result ?? '';
  }

  // Validates the config with the real libbox in the service process,
  // without starting anything; same empty-means-success contract as start.
  Future<String> checkConfig(String configPath) async {
    final result = await _channel.invokeMethod<String>('checkConfig', {
      'configPath': configPath,
    });
    return result ?? '';
  }

  // The native side confirms only on a STOPPED ledger and reports the
  // ledger snapshot either way, so an unconfirmed stop can name the
  // state it was left in.
  Future<SingBoxStopReport> stop() async {
    final result = await _channel.invokeMapMethod<String, Object?>('stop');
    return SingBoxStopReport(
      stopped: result?['stopped'] == true,
      ledger: result?['ledger'] as String? ?? 'state=none pid=-1',
    );
  }

  Future<bool> isRunning() async {
    final result = await _channel.invokeMethod<bool>('isRunning');
    return result ?? false;
  }
}

SingBoxService? _singBoxService;

SingBoxService? get singBoxService =>
    system.isAndroid ? (_singBoxService ??= SingBoxService()) : null;
