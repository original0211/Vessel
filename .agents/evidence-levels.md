# Seven-surface evidence levels

What kind of proof stands behind each surface, stated plainly so a green CI
run is never mistaken for a device-verified feature. Established 2026-12-11
(EMBER-A3, design review item D6-2). Release checklists cite this table; a
surface may only be claimed at the level recorded here.

Levels, weakest to strongest:

- **Mock** — unit/widget tests with fakes only; no real core, no device.
- **Real core** — exercised against a real mihomo/sing-box binary or a real
  network source, off-device.
- **Device** — verified on Brody's physical Windows / Android hardware.
  All device evidence so far comes from one machine per platform; treat it
  as a single sample, not a matrix.

| Surface | Level | Evidence on record | Known gap |
| --- | --- | --- | --- |
| Import （导入） | Device | Parser/import tests; subscription link + file import smoke on device in the v1.4.x checklists | Slow/failed-source feedback reworked in batch A (B4-6), awaiting device re-check |
| Nodes （节点） | Device | Node list/delay tests; daily device use of list, delay and selection | Large-list (1000 nodes) behaviour unmeasured |
| Speed test （测速） | Device | Real-source lab runs (Cloudflare/OVH); v1.4.4 device results (Windows sing-box 119 Mbps, mihomo producing numbers) | Single-connection only; result-state labelling pending (batch B) |
| Routing （路由） | Mock | Rule/template/render tests incl. degradation ledger | Routing-template labels still on the v1.4.5 device checklist, not yet returned |
| Logs （日志） | Mock | Ring-buffer capture + redaction tests (EMBER-A1) | Default capture not yet device-verified |
| Tray （托盘） | Device | Tray menu/lifecycle tests; Windows device matrix since v1.2.0 incl. TUN toggle | Tray state colours are registered exceptions, not re-audited per release |
| VPN | Device | Android VPN acceptance closed at v1.4.2; core-switch device history | Switch fault-injection matrix not yet built (batch B) |

## Rules

1. Update this table in the same change that raises or lowers a level, with
   the evidence (test file, checklist, date) named.
2. A release note may claim "device-verified" only for surfaces at Device
   level whose checklist items for that release actually returned.
3. Downgrades are recorded, not hidden: if a surface regresses to Mock-only
   proof, the table says so in that release.
