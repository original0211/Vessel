import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:kfusion/common/common.dart';
import 'package:kfusion/models/models.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/app_paths.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;

  setUpAll(() async {
    tempDir = Directory.systemTemp.createTempSync('profile_save_test');
    await useAppPaths(tempDir);
  });

  tearDownAll(() {
    try {
      tempDir.deleteSync(recursive: true);
    } catch (_) {}
  });

  group('Profile.saveFile', () {
    // EditProfileView relies on this throwing rather than silently
    // succeeding, so a caller-level try/catch can surface the failure.
    test('rejects an invalid config without touching the saved file', () async {
      final profile = Profile.normal(label: 'p');
      final bytes = Uint8List.fromList(utf8.encode('bad: ['));

      await expectLater(
        profile.saveFile(bytes, validate: (_, _) async => 'invalid config'),
        throwsA(
          isA<MessageException>().having(
            (e) => e.message,
            'message',
            'invalid config',
          ),
        ),
      );

      final savedFile = await profile.file;
      expect(await savedFile.length(), 0);
    });

    test('copies validated bytes and stamps the update time', () async {
      final profile = Profile.normal(label: 'p');
      final bytes = Uint8List.fromList(utf8.encode('proxies: []'));

      final saved = await profile.saveFile(bytes, validate: (_, _) async => '');

      expect(saved.lastUpdateDate, isNotNull);
      final savedFile = await profile.file;
      expect(await savedFile.readAsString(), 'proxies: []');
    });

    test('a failed save keeps the previous bytes and no residue', () async {
      final profile = Profile.normal(label: 'p');
      await profile.saveFile(
        Uint8List.fromList(utf8.encode('proxies: [old]')),
        validate: (_, _) async => '',
      );

      await expectLater(
        profile.saveFile(
          Uint8List.fromList(utf8.encode('bad: [')),
          validate: (_, _) async => 'invalid config',
        ),
        throwsA(isA<MessageException>()),
      );

      final savedFile = await profile.file;
      expect(await savedFile.readAsString(), 'proxies: [old]');
      final residue = savedFile.parent
          .listSync()
          .where((e) => e.path.endsWith('.tmp'))
          .toList();
      expect(residue, isEmpty);
    });

    test('a valid save replaces the previous bytes', () async {
      final profile = Profile.normal(label: 'p');
      await profile.saveFile(
        Uint8List.fromList(utf8.encode('proxies: [old]')),
        validate: (_, _) async => '',
      );
      await profile.saveFile(
        Uint8List.fromList(utf8.encode('proxies: [new]')),
        validate: (_, _) async => '',
      );
      final savedFile = await profile.file;
      expect(await savedFile.readAsString(), 'proxies: [new]');
    });

    test('validates with the profile age key', () async {
      final profile = Profile.normal(
        label: 'p',
      ).copyWith(ageSecretKey: 'AGE-SECRET-KEY-1A');
      final bytes = Uint8List.fromList(utf8.encode('proxies: []'));
      String? ageSecretKey;

      await profile.saveFile(
        bytes,
        validate: (_, key) async {
          ageSecretKey = key;
          return '';
        },
      );

      expect(ageSecretKey, 'AGE-SECRET-KEY-1A');
    });
  });
}
