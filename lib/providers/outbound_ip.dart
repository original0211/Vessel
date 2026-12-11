import 'package:kfusion/common/service_probe.dart';
import 'package:kfusion/features/config_hub/singbox_action.dart';
import 'package:kfusion/models/models.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'core.dart';
import 'route_state.dart';
import 'routed_probe.dart';

part 'generated/outbound_ip.g.dart';

/// Keyed by the outbound a lookup pins: a node name, `DIRECT`, or
/// [routedOutbound] for whatever the rules pick right now.
@Riverpod(keepAlive: true)
class OutboundIpProbe extends _$OutboundIpProbe
    with RoutedProbe<String, IpInfo> {
  @override
  RoutedProbeState<String, IpInfo> build() => buildProbe();

  @override
  Future<Map<String, ProbeAnswer<IpInfo>>> probe(
    String target,
    RouteState route,
  ) async {
    // Under a sing-box bearer the dial still pins DIRECT: the mihomo
    // tunnel is not bearing, and the direct dial is captured by the
    // sing-box TUN, so the answer is the real exit either way. The
    // displayed node comes from the panel leaf, not this chain.
    final proxyName =
        target == routedOutbound &&
            (!route.proxied || bearingSingBoxApi(ref) != null)
        ? directOutbound
        : target;
    final result = await lookupOutboundIp(
      ref.read(coreHandlerProvider),
      proxyName,
    );
    final value = parseOutboundIp(result);
    final chains = result?.chains ?? const <String>[];
    final exit = chains.firstOrNull;
    return {
      target: ProbeAnswer(
        value: value,
        coreEpoch: result?.coreEpoch,
        picksVersion: result?.picksVersion,
        chains: chains,
      ),
      // A node leaves through the same address whatever it is asked for.
      if (value != null && exit != null && exit != target)
        exit: ProbeAnswer(
          value: value,
          coreEpoch: result?.coreEpoch,
          picksVersion: result?.picksVersion,
          chains: [exit],
        ),
    };
  }
}
