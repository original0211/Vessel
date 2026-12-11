import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kfusion/core/singbox/singbox_message.dart';
import 'package:kfusion/features/config_hub/singbox_degradations.dart';
import 'package:kfusion/core/singbox/singbox_runner.dart';
import 'package:kfusion/enum/enum.dart';
import 'package:kfusion/features/config_hub/singbox_action.dart';
import 'package:kfusion/features/config_hub/singbox_render.dart';
import 'package:kfusion/plugins/singbox.dart';

void main() {
  Future<void> noPause(Duration duration) async {}

  test(
    'waitForValue returns true immediately when already at target',
    () async {
      var reads = 0;
      final result = await waitForValue<int>(
        read: () async => ++reads,
        target: 1,
        pause: noPause,
      );
      expect(result, isTrue);
      expect(reads, 1);
    },
  );

  test('waitForValue polls until the value reaches the target', () async {
    var reads = 0;
    final result = await waitForValue<String>(
      read: () async => ++reads >= 3 ? 'disconnected' : 'connected',
      target: 'disconnected',
      pause: noPause,
    );
    expect(result, isTrue);
    expect(reads, 3);
  });

  group('runSingBoxStop', () {
    const stoppedReport = SingBoxStopReport(
      stopped: true,
      ledger: 'state=STOPPED pid=4242',
    );

    test('shows stopping before a delayed stop confirms', () async {
      final phases = <String>[];
      final pending = runSingBoxStop(
        mechanics: () async {
          await Future<void>.delayed(const Duration(milliseconds: 20));
          return stoppedReport;
        },
        timeout: const Duration(seconds: 1),
        onStopping: () => phases.add('stopping'),
      );
      expect(phases, ['stopping']);
      final result = await pending;
      expect(result.outcome, SingBoxStopOutcome.stopped);
      expect(result.reason, SingBoxStopReason.confirmed);
      expect(
        singBoxStopLogLine(result),
        'sing-box stop confirmed ledger=state=STOPPED pid=4242',
      );
    });

    test('a false answer reads unconfirmed, never stopped', () async {
      final result = await runSingBoxStop(
        mechanics: () async => const SingBoxStopReport(
          stopped: false,
          ledger: 'state=RUNNING pid=4242',
        ),
        timeout: const Duration(seconds: 1),
        onStopping: () {},
      );
      expect(result.outcome, SingBoxStopOutcome.unconfirmed);
      expect(result.reason, SingBoxStopReason.refused);
      expect(
        singBoxStopLogLine(result),
        'sing-box stop unconfirmed: reason=refused '
        'ledger=state=RUNNING pid=4242; still shown running',
      );
    });

    test('a stop that outlives the timeout reads unconfirmed', () async {
      final phases = <String>[];
      final result = await runSingBoxStop(
        mechanics: () => Future<SingBoxStopReport>.delayed(
          const Duration(milliseconds: 200),
          () => stoppedReport,
        ),
        timeout: const Duration(milliseconds: 20),
        onStopping: () => phases.add('stopping'),
      );
      expect(phases, ['stopping']);
      expect(result.outcome, SingBoxStopOutcome.unconfirmed);
      expect(result.reason, SingBoxStopReason.timeout);
      expect(
        singBoxStopLogLine(result),
        'sing-box stop unconfirmed: reason=timeout; still shown running',
      );
    });

    test('a throwing channel reads unconfirmed', () async {
      final result = await runSingBoxStop(
        mechanics: () async => throw StateError('channel gone'),
        timeout: const Duration(seconds: 1),
        onStopping: () {},
      );
      expect(result.outcome, SingBoxStopOutcome.unconfirmed);
      expect(result.reason, SingBoxStopReason.error);
      expect(
        singBoxStopLogLine(result),
        'sing-box stop unconfirmed: reason=error; still shown running',
      );
    });
  });

  group('ensureMihomoStopped', () {
    test('does nothing when mihomo is not running', () async {
      var stops = 0;
      await ensureMihomoStopped(
        mihomoRunning: () => false,
        stopMihomo: () async {
          stops++;
          return true;
        },
      );
      expect(stops, 0);
    });

    test('proceeds once the stop chain answers', () async {
      var running = true;
      await ensureMihomoStopped(
        mihomoRunning: () => running,
        stopMihomo: () async {
          running = false;
          return true;
        },
      );
      expect(running, isFalse);
    });

    test('aborts the start when the stop goes unanswered', () async {
      await expectLater(
        ensureMihomoStopped(
          mihomoRunning: () => true,
          stopMihomo: () async => false,
        ),
        throwsA(
          isA<SingBoxMihomoStopException>().having(
            (e) => e.message.code,
            'code',
            SingBoxMsg.detailMihomoStopFailed,
          ),
        ),
      );
    });

    test('proceeds when the post-stop verification passes', () async {
      var verified = 0;
      await ensureMihomoStopped(
        mihomoRunning: () => true,
        stopMihomo: () async => true,
        verifyStopped: () async {
          verified++;
          return true;
        },
      );
      expect(verified, 1);
    });

    test(
      'verifies release even when the run flag already reads stopped',
      () async {
        var stops = 0;
        var verified = 0;
        await ensureMihomoStopped(
          mihomoRunning: () => false,
          stopMihomo: () async {
            stops++;
            return true;
          },
          verifyStopped: () async {
            verified++;
            return true;
          },
        );
        expect(stops, 0);
        expect(verified, 1);
      },
    );

    test(
      'aborts when the flag reads stopped but the port stays held',
      () async {
        final holder = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
        addTearDown(holder.close);
        await expectLater(
          ensureMihomoStopped(
            mihomoRunning: () => false,
            stopMihomo: () async => true,
            verifyStopped: () => CoreSwitch(
              portWaitTimeout: const Duration(milliseconds: 300),
              portPollInterval: const Duration(milliseconds: 50),
            ).awaitPortFree(holder.port),
          ),
          throwsA(
            isA<SingBoxMihomoStopException>().having(
              (e) => e.message.code,
              'code',
              SingBoxMsg.detailMihomoStopUnreleased,
            ),
          ),
        );
      },
    );

    test('proceeds once the holder releases the port', () async {
      final holder = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
      final port = holder.port;
      final closing = Future<void>.delayed(
        const Duration(milliseconds: 200),
        holder.close,
      );
      await ensureMihomoStopped(
        mihomoRunning: () => false,
        stopMihomo: () async => true,
        verifyStopped: () => CoreSwitch(
          portWaitTimeout: const Duration(seconds: 5),
          portPollInterval: const Duration(milliseconds: 50),
        ).awaitPortFree(port),
      );
      await closing;
    });

    test('aborts when the core answers but keeps the port', () async {
      await expectLater(
        ensureMihomoStopped(
          mihomoRunning: () => true,
          stopMihomo: () async => true,
          verifyStopped: () async => false,
        ),
        throwsA(
          isA<SingBoxMihomoStopException>().having(
            (e) => e.message.code,
            'code',
            SingBoxMsg.detailMihomoStopUnreleased,
          ),
        ),
      );
    });
  });

  group('awaitMixedPortRelease', () {
    test('returns true at once when the port is already free', () async {
      var checks = 0;
      final released = await awaitMixedPortRelease(
        7890,
        isPortFree: (_) async {
          checks++;
          return true;
        },
      );
      expect(released, isTrue);
      expect(checks, 1);
    });

    test('waits until the holder lets go', () async {
      var checks = 0;
      final released = await awaitMixedPortRelease(
        7890,
        isPortFree: (_) async => ++checks >= 3,
        timeout: const Duration(seconds: 5),
      );
      expect(released, isTrue);
      expect(checks, 3);
    });

    test('returns false when the port stays held past the budget', () async {
      final released = await awaitMixedPortRelease(
        7890,
        isPortFree: (_) async => false,
        timeout: const Duration(milliseconds: 300),
      );
      expect(released, isFalse);
    });
  });

  group('portOccupiedDetail', () {
    const binary = r'C:\Users\me\AppData\KFusion\sing-box.exe';

    test('names an unidentified holder as unjudged', () async {
      final detail = await portOccupiedDetail(
        port: 7890,
        singBoxBinary: binary,
        findOwner: (_) async => null,
      );
      expect(
        detail,
        const SingBoxMessage(SingBoxMsg.portBusyUnknown, args: {'port': 7890}),
      );
    });

    test('names a leftover sing-box of this app', () async {
      final detail = await portOccupiedDetail(
        port: 7890,
        singBoxBinary: binary,
        findOwner: (_) async => const PortOwnerInfo(
          pid: 777,
          imageName: 'sing-box.exe',
          executablePath: binary,
        ),
      );
      expect(
        detail,
        const SingBoxMessage(
          SingBoxMsg.portBusyLeftoverSingBox,
          args: {'port': 7890, 'pid': 777},
        ),
      );
    });

    test('names the app mihomo core process', () async {
      final detail = await portOccupiedDetail(
        port: 7890,
        singBoxBinary: binary,
        findOwner: (_) async => const PortOwnerInfo(
          pid: 888,
          imageName: 'VesselCore.exe',
          executablePath: r'C:\Program Files\Vessel\VesselCore.exe',
        ),
      );
      expect(
        detail,
        const SingBoxMessage(
          SingBoxMsg.portBusyOwnMihomo,
          args: {'port': 7890, 'pid': 888},
        ),
      );
    });

    test('names a foreign program by image and pid', () async {
      final detail = await portOccupiedDetail(
        port: 7890,
        singBoxBinary: binary,
        findOwner: (_) async =>
            const PortOwnerInfo(pid: 999, imageName: 'other.exe'),
      );
      expect(
        detail,
        const SingBoxMessage(
          SingBoxMsg.portBusyNamedProgram,
          args: {'port': 7890, 'name': 'other.exe', 'pid': 999},
        ),
      );
    });

    test(
      'falls back to the executable file name without an image name',
      () async {
        final detail = await portOccupiedDetail(
          port: 7890,
          singBoxBinary: binary,
          findOwner: (_) async => const PortOwnerInfo(
            pid: 555,
            imageName: '',
            executablePath: r'C:\tools\proxy.exe',
          ),
        );
        expect(
          detail,
          const SingBoxMessage(
            SingBoxMsg.portBusyNamedProgram,
            args: {'port': 7890, 'name': 'proxy.exe', 'pid': 555},
          ),
        );
      },
    );

    test('names a holder with neither image nor path as unknown', () async {
      final detail = await portOccupiedDetail(
        port: 7890,
        singBoxBinary: binary,
        findOwner: (_) async => const PortOwnerInfo(pid: 556, imageName: ''),
      );
      expect(
        detail,
        const SingBoxMessage(
          SingBoxMsg.portBusyUnknownProgram,
          args: {'port': 7890, 'pid': 556},
        ),
      );
    });
  });

  group('waitForSingBoxApi', () {
    test('an answering probe means ready', () async {
      final detail = await waitForSingBoxApi(() async {}, pause: noPause);
      expect(detail, isNull);
    });

    test('a probe that answers after failures still means ready', () async {
      var attempts = 0;
      final detail = await waitForSingBoxApi(() async {
        if (++attempts < 3) {
          throw StateError('connection refused');
        }
      }, pause: noPause);
      expect(detail, isNull);
      expect(attempts, 3);
    });

    test('a silent probe yields the last error as detail', () async {
      final detail = await waitForSingBoxApi(
        () async => throw StateError('connection refused'),
        timeout: const Duration(milliseconds: 30),
        interval: const Duration(milliseconds: 5),
        pause: noPause,
      );
      expect(detail, isNotNull);
      expect(detail!.messages, const [
        SingBoxMessage(SingBoxMsg.detailPanelUnresponsive),
      ]);
      expect(detail.rawDetail, contains('connection refused'));
    });
  });

  test('waitForValue gives up after the timeout', () async {
    var reads = 0;
    final result = await waitForValue<String>(
      read: () async {
        reads++;
        return 'connected';
      },
      target: 'disconnected',
      timeout: const Duration(milliseconds: 30),
      interval: const Duration(milliseconds: 5),
      pause: noPause,
    );
    expect(result, isFalse);
    expect(reads, greaterThan(1));
  });

  group('config writers', () {
    late Directory dir;

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('singbox-config-write');
    });

    tearDown(() async {
      await dir.delete(recursive: true);
    });

    test('a native config is written byte for byte', () async {
      const text = '''
{
    "outbounds": [
        {"type": "vless", "tag": "节点", "server": "203.0.113.9", "server_port": 443, "uuid": "u"}
    ]
}
''';
      final stale = File('${dir.path}/degradations.json');
      await stale.writeAsString('[]');
      final path = await writeNativeSingBoxConfig(dir, text);
      expect(path, '${dir.path}/config.json');
      expect(
        await File(path).readAsBytes(),
        utf8.encode(text),
        reason: 'no re-encode: whitespace and wording survive verbatim',
      );
      expect(
        await stale.exists(),
        isFalse,
        reason: 'a rendered ledger must not be read as this config\u2019s own',
      );
    });

    test('a rendered config still lands beside its ledger', () async {
      final rendered = renderSingBoxFromClash({
        'proxies': [
          {
            'name': 'SS-1',
            'type': 'ss',
            'server': '203.0.113.2',
            'port': 8388,
            'cipher': 'aes-256-gcm',
            'password': 'pw',
          },
          {
            'name': 'OVPN',
            'type': 'openvpn',
            'server': '203.0.113.1',
            'port': 1194,
          },
        ],
      }, secret: 's');
      final path = await writeRenderedSingBoxConfig(dir, rendered);
      expect(await File(path).readAsString(), jsonEncode(rendered.config));
      final ledger =
          jsonDecode(await File('${dir.path}/degradations.json').readAsString())
              as List;
      expect(ledger, [
        for (final degradation in rendered.degradations)
          await singBoxDegradationLedgerEntry(degradation),
      ]);
      expect(ledger, isNotEmpty);
    });
  });

  group('reclaimStartupOrphans', () {
    const binary = r'C:\app\sing-box.exe';

    test('does nothing when no binary is installed', () async {
      var calls = 0;
      await reclaimStartupOrphans(
        locateBinary: () async => null,
        reclaim: (_) async {
          calls++;
          return 0;
        },
        portFree: () async {
          calls++;
          return true;
        },
        occupiedDetail: (_) async => 'detail',
        info: (_) {},
        warning: (_) {},
      );
      expect(calls, 0);
    });

    test('logs the reclaim count and stays quiet on a free port', () async {
      final infos = <String>[];
      final warnings = <String>[];
      await reclaimStartupOrphans(
        locateBinary: () async => binary,
        reclaim: (path) async {
          expect(path, binary);
          return 2;
        },
        portFree: () async => true,
        occupiedDetail: (_) async => 'detail',
        info: infos.add,
        warning: warnings.add,
      );
      expect(infos, [
        'startup self-check reclaimed 2 leftover sing-box processes',
      ]);
      expect(warnings, isEmpty);
    });

    test('warns with the owner detail while the port stays occupied', () async {
      final warnings = <String>[];
      await reclaimStartupOrphans(
        locateBinary: () async => binary,
        reclaim: (_) async => 0,
        portFree: () async => false,
        occupiedDetail: (path) async {
          expect(path, binary);
          return '端口 7890 仍被其他程序占用（未能判定属主），sing-box 未启动';
        },
        info: (_) {},
        warning: warnings.add,
      );
      expect(warnings, [
        'startup self-check: 端口 7890 仍被其他程序占用（未能判定属主），sing-box 未启动',
      ]);
    });

    test('reports a locate failure instead of throwing', () async {
      final warnings = <String>[];
      await reclaimStartupOrphans(
        locateBinary: () async => throw StateError('disk gone'),
        reclaim: (_) async => 0,
        portFree: () async => true,
        occupiedDetail: (_) async => 'detail',
        info: (_) {},
        warning: warnings.add,
      );
      expect(
        warnings.single,
        contains(
          'startup self-check failed to reclaim leftover sing-box processes',
        ),
      );
      expect(warnings.single, contains('disk gone'));
    });

    test('reports a reclaim failure instead of throwing', () async {
      final warnings = <String>[];
      await reclaimStartupOrphans(
        locateBinary: () async => binary,
        reclaim: (_) async => throw StateError('enum broke'),
        portFree: () async => true,
        occupiedDetail: (_) async => 'detail',
        info: (_) {},
        warning: warnings.add,
      );
      expect(
        warnings.single,
        contains(
          'startup self-check failed to reclaim leftover sing-box processes',
        ),
      );
    });
  });

  group('syncModeToSingBox', () {
    setUpAll(() {
      HttpOverrides.global = null;
    });

    Future<HttpServer> serve(
      void Function(String method, String path, String body) record, {
      int status = HttpStatus.noContent,
    }) async {
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      server.listen((request) async {
        final body = await utf8.decodeStream(request);
        record(request.method, request.uri.path, body);
        request.response.statusCode = status;
        await request.response.close();
      });
      return server;
    }

    test('pushes the current mode to a rendered bearer', () async {
      final seen = <String>[];
      final server = await serve(
        (method, path, body) => seen.add('$method $path $body'),
      );
      addTearDown(server.close);
      final warnings = <String>[];
      await syncModeToSingBox(
        api: SingBoxClashApi(port: server.port, secret: 's'),
        rendered: true,
        mode: Mode.global,
        warning: warnings.add,
      );
      expect(seen, ['PATCH /configs {"mode":"Global"}']);
      expect(warnings, isEmpty);
    });

    test('pushes direct mode with sing-box spelling', () async {
      final seen = <String>[];
      final server = await serve(
        (method, path, body) => seen.add('$method $path $body'),
      );
      addTearDown(server.close);
      await syncModeToSingBox(
        api: SingBoxClashApi(port: server.port, secret: 's'),
        rendered: true,
        mode: Mode.direct,
        warning: (_) {},
      );
      expect(seen, ['PATCH /configs {"mode":"Direct"}']);
    });

    test('skips a native config and a missing bearer', () async {
      var hits = 0;
      final server = await serve((_, _, _) => hits++);
      addTearDown(server.close);
      final api = SingBoxClashApi(port: server.port, secret: 's');
      await syncModeToSingBox(
        api: api,
        rendered: false,
        mode: Mode.direct,
        warning: (_) {},
      );
      await syncModeToSingBox(
        api: null,
        rendered: true,
        mode: Mode.direct,
        warning: (_) {},
      );
      expect(hits, 0);
    });

    test('warns instead of throwing when the panel refuses', () async {
      final server = await serve((_, _, _) {}, status: HttpStatus.badRequest);
      addTearDown(server.close);
      final warnings = <String>[];
      await syncModeToSingBox(
        api: SingBoxClashApi(port: server.port, secret: 's'),
        rendered: true,
        mode: Mode.rule,
        warning: warnings.add,
      );
      expect(warnings.single, contains('sing-box mode sync failed'));
    });
  });
}
