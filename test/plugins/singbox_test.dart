import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kfusion/plugins/singbox.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel(singBoxChannelName);
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  tearDown(() {
    messenger.setMockMethodCallHandler(channel, null);
  });

  test('start passes the config path and returns an empty success', () async {
    MethodCall? captured;
    messenger.setMockMethodCallHandler(channel, (call) async {
      captured = call;
      return '';
    });
    final service = SingBoxService(channel: channel);
    final result = await service.start('/data/app/singbox/config.json');
    expect(result, '');
    expect(captured?.method, 'start');
    expect(captured?.arguments, {
      'configPath': '/data/app/singbox/config.json',
    });
  });

  test('start surfaces the native error message', () async {
    messenger.setMockMethodCallHandler(channel, (call) async {
      return 'VPN 权限未授予，sing-box 未启动';
    });
    final service = SingBoxService(channel: channel);
    expect(await service.start('/tmp/config.json'), 'VPN 权限未授予，sing-box 未启动');
  });

  test('checkConfig passes the path and returns the native verdict', () async {
    MethodCall? captured;
    messenger.setMockMethodCallHandler(channel, (call) async {
      captured = call;
      return 'legacy special outbound block is removed';
    });
    final service = SingBoxService(channel: channel);
    final result = await service.checkConfig('/data/app/singbox/config.json');
    expect(result, 'legacy special outbound block is removed');
    expect(captured?.method, 'checkConfig');
    expect(captured?.arguments, {
      'configPath': '/data/app/singbox/config.json',
    });
  });

  test('stop maps the native ledger report', () async {
    final methods = <String>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      methods.add(call.method);
      return call.method == 'stop'
          ? {'stopped': true, 'ledger': 'state=STOPPED pid=4242'}
          : true;
    });
    final service = SingBoxService(channel: channel);
    final report = await service.stop();
    expect(report.stopped, isTrue);
    expect(report.ledger, 'state=STOPPED pid=4242');
    expect(await service.isRunning(), isTrue);
    expect(methods, ['stop', 'isRunning']);
  });

  test('null native results fall back to safe defaults', () async {
    messenger.setMockMethodCallHandler(channel, (call) async => null);
    final service = SingBoxService(channel: channel);
    expect(await service.start('/tmp/config.json'), '');
    final report = await service.stop();
    expect(report.stopped, isFalse);
    expect(report.ledger, 'state=none pid=-1');
    expect(await service.isRunning(), isFalse);
  });
}
