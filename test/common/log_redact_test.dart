import 'package:kfusion/common/log_redact.dart';
import 'package:test/test.dart';

void main() {
  group('redactLogText', () {
    test('masks a subscription URL query but keeps host and path', () {
      final line = redactLogText(
        'fetch https://sub.example.com/api/v1/client?token=abc123&flag=clash'
        ' failed',
      );
      expect(line, contains('https://sub.example.com/api/v1/client'));
      expect(line, isNot(contains('abc123')));
      expect(line, contains('<redacted>'));
    });

    test('masks URL userinfo', () {
      final line = redactLogText('dial https://user:p4ss@node.example.com:443');
      expect(line, isNot(contains('p4ss')));
      expect(line, contains('node.example.com:443'));
    });

    test('masks node share links whole', () {
      for (final uri in [
        'ss://YWVzLTI1Ni1nY206cGFzc3dvcmQ@1.2.3.4:8388#node',
        'vmess://eyJ2IjoiMiIsInBzIjoibm9kZSJ9',
        'trojan://secretpass@node.example.com:443?sni=example.com',
        'vless://123e4567-e89b-12d3-a456-426614174000@node.example.com:443',
      ]) {
        final line = redactLogText('import $uri done');
        expect(line, isNot(contains('password')), reason: uri);
        expect(line, isNot(contains('secretpass')), reason: uri);
        expect(line, isNot(contains('eyJ2IjoiMiI')), reason: uri);
        expect(line, isNot(contains('123e4567')), reason: uri);
        expect(line, contains('://<redacted>'), reason: uri);
      }
    });

    test('masks credential key values in plain and JSON shapes', () {
      final line = redactLogText(
        '{"password": "hunter2", "uuid": "123e4567-e89b-12d3-a456-'
        '426614174000"} secret=shh token: abc authorization=Bearerxyz',
      );
      expect(line, isNot(contains('hunter2')));
      expect(line, isNot(contains('123e4567')));
      expect(line, isNot(contains('shh')));
      expect(line, isNot(contains('Bearerxyz')));
    });

    test('masks a bare UUID and a bearer token', () {
      final line = redactLogText(
        'id 123e4567-e89b-12d3-a456-426614174000 Bearer abc.def.ghi',
      );
      expect(line, isNot(contains('123e4567')));
      expect(line, isNot(contains('abc.def.ghi')));
    });

    test('leaves an ordinary diagnostic line untouched', () {
      const line =
          '[TCP] 127.0.0.1:51000 --> example.com:443 match '
          'DomainSuffix(example.com) using PROXY[node-1]';
      expect(redactLogText(line), line);
    });
  });
}
