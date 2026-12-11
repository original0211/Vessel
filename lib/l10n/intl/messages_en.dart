// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(count, skipped) =>
      "${count} to add, ${skipped} skipped as existing";

  static String m1(path) => "Binary: ${path}";

  static String m2(detail) => "Couldn\'t clear the data: ${detail}";

  static String m3(code) =>
      "Windows refused to run VesselCore.exe (error ${code}). An app control policy such as Smart App Control or AppLocker blocks unsigned programs; allow Vessel in that policy or turn it off, then try again.";

  static String m4(core) => "${core} not running";

  static String m5(restored) =>
      "The profile could not be applied, so ${restored} is running again. Try again in a moment.";

  static String m6(detail) => "Original message: ${detail}";

  static String m7(core) =>
      "The current profile cannot be converted for ${core}, so the switch was cancelled. Adjust the profile, then try again.";

  static String m8(core) =>
      "${core} failed to start. Check the logs, then try again.";

  static String m9(core, restored) =>
      "${core} failed to start, so ${restored} is running again. Try again in a moment.";

  static String m10(core) => "Starting ${core}…";

  static String m11(name) =>
      "The app failed to finish launching twice in a row. To break the loop, the profile ${name} has been deselected and automatic setup was skipped. You can select it again at any time.";

  static String m12(url) => "Do you want to create a profile from ${url}?";

  static String m13(message) => "The core cannot parse this proxy: ${message}";

  static String m14(proxy, target) =>
      "${proxy} dials through ${target}, which leads back to ${proxy}, so the dial loops";

  static String m15(name) =>
      "The name ${name} is already used by another proxy or proxy group";

  static String m16(path) =>
      "Proxy groups reference each other in a loop: ${path}";

  static String m17(name) =>
      "The empty fallback must be a proxy, but ${name} does not exist or is a proxy group";

  static String m18(name, message) =>
      "${name} is not a valid regex: ${message}";

  static String m19(name) => "The dialer proxy ${name} does not exist";

  static String m20(names) => "These proxy providers do not exist: ${names}";

  static String m21(names) =>
      "These proxies or policies do not exist: ${names}";

  static String m22(name) =>
      "${name} is a built-in policy name and cannot be used here";

  static String m23(count) =>
      "${Intl.plural(count, one: '1 day ago', other: '${count} days ago')}";

  static String m24(count) => "${Intl.plural(count, other: '${count}d ago')}";

  static String m25(count) => " · ${count} failed";

  static String m26(count) => "last ${count}";

  static String m27(label) =>
      "Are you sure you want to delete the selected ${label}?";

  static String m28(count) => "Delete ${count} excluded SSIDs?";

  static String m29(label) => "Are you sure you want to delete this ${label}?";

  static String m30(label) => "${label} details";

  static String m31(name) =>
      "Dialing through ${name} leads back to the proxy that uses it, so the connection was stopped";

  static String m32(base, route) => "${base} (via ${route})";

  static String m33(label) => "${label} cannot be empty";

  static String m34(label) =>
      "${label} already exists. Please use a different name, or delete the existing item first and try again.";

  static String m35(count) => "${count} items failed";

  static String m36(label, message) => "${label}: ${message}";

  static String m37(name) => "${name} is already up to date";

  static String m38(name) => "${name} updated";

  static String m39(count) =>
      "${Intl.plural(count, one: '1 hour ago', other: '${count} hours ago')}";

  static String m40(count) => "${Intl.plural(count, other: '${count}h ago')}";

  static String m41(target) => "${target} is an invalid policy";

  static String m42(ruleSet) => "${ruleSet} is an invalid rule set";

  static String m43(subRule) => "${subRule} is an invalid SUB_RULE";

  static String m44(count) =>
      "${Intl.plural(count, one: '1 item', other: '${count} items')}";

  static String m45(line, message) => "Line ${line}: ${message}";

  static String m46(appName) =>
      "1. Open System Settings > Privacy & Security\n2. Choose Location Services\n3. Find and check ${appName} in the list\n\nWhen you are done, return to the app to continue. Thank you for your cooperation.";

  static String m47(count) =>
      "Captured by default. The latest ${count} entries are kept in memory and cleared when the app restarts. Credentials are masked in the list and in exports.";

  static String m48(label, max) => "${label} must be at most ${max} characters";

  static String m49(count) =>
      "${Intl.plural(count, one: '1 minute ago', other: '${count} minutes ago')}";

  static String m50(count) => "${Intl.plural(count, other: '${count}m ago')}";

  static String m51(count) =>
      "${Intl.plural(count, one: '1 month ago', other: '${count} months ago')}";

  static String m52(count) => "${Intl.plural(count, other: '${count}mo ago')}";

  static String m53(code) =>
      "The server denied access (HTTP ${code}). The link may have expired, or the credentials are wrong";

  static String m54(code) =>
      "The server rejected the request (HTTP ${code}). Please check that the link and credentials are correct, then try again.";

  static String m55(code) =>
      "Nothing was found at this address (HTTP ${code}). Check that the URL is correct";

  static String m56(detail) => "Network request failed: ${detail}";

  static String m57(code) =>
      "The server ran into a problem (HTTP ${code}). Try again later";

  static String m58(label) => "No ${label} yet";

  static String m59(label, min, max) =>
      "${label} must be between ${min} and ${max}";

  static String m60(label) => "${label} must be a number";

  static String m61(label) => "Deleted \"${label}\"";

  static String m62(label, nodes, rules) =>
      "Imported “${label}”: ${nodes} node(s), ${rules} rule(s).";

  static String m63(label) =>
      "Imported “${label}” (node and rule counts unknown).";

  static String m64(count) => "Imported ${count} profile(s).";

  static String m65(name, count) => "${name} and others (${count} proxies)";

  static String m66(count) => "Pruned ${count} cache files.";

  static String m67(count) =>
      "${count} custom profiles were converted to regular profiles (their effects are baked into the profile file)";

  static String m68(path) => "A pre-restore snapshot was saved to ${path}.";

  static String m69(names) =>
      "Could not convert: ${names}. They were kept unchanged and not applied.";

  static String m70(appName) => "${appName} (Safe mode)";

  static String m71(count) =>
      "${Intl.plural(count, one: '1 second', other: '${count} seconds')}";

  static String m72(link) => "No proxy could be read from ${link}";

  static String m73(member) =>
      "Member ${member} is unavailable under sing-box and was pruned. To make this take effect, please switch to the mihomo core.";

  static String m74(type) =>
      "Group type ${type} is not carried over; only select and url-test are. Please change the group type to select or url-test and import again, or switch to the mihomo core.";

  static String m75(type) =>
      "Protocol ${type} is not supported by sing-box. To make this take effect, please switch to the mihomo core.";

  static String m76(count) =>
      "${count} subscription rules were not carried over; the built-in template applies. To use the subscription rules, please switch to the mihomo core or adjust the routing template.";

  static String m77(type) =>
      "Group type ${type} is not carried over (the contract keeps only select / url-test)";

  static String m78(member) =>
      "Member ${member} is unusable in sing-box and was dropped";

  static String m79(type) =>
      "Protocol ${type} is outside the sing-box render contract";

  static String m80(count) =>
      "A total of ${count} subscription rules were not carried over; the built-in template applies";

  static String m81(count) => "${count} sing-box degradations";

  static String m82(count) =>
      "${count} items in this profile are degraded under sing-box; the list names each one.";

  static String m83(seconds) =>
      "The sing-box process is still running, but its panel channel did not answer within ${seconds} seconds, so this start was stopped. Please retry; if it keeps happening, check the logs or switch to the mihomo core.";

  static String m84(code) =>
      "sing-box exited shortly after starting (exit code ${code}).";

  static String m85(seconds) =>
      "sing-box is starting slowly and is still not ready after ${seconds} seconds. Please wait a little longer; if it stays unresponsive, check the logs.";

  static String m86(port) =>
      "The previous core has not released port ${port}; the switch was aborted.";

  static String m87(routes) =>
      "Downloading sing-box failed: tried ${routes} in turn, none succeeded. Check the network and retry.";

  static String m88(statusCode) =>
      "Downloading sing-box failed: the server returned ${statusCode}. Please try again later. If it keeps failing, check the network and download again.";

  static String m89(arch) =>
      "Unsupported Windows architecture: ${arch}. Please use a build that matches this machine, or keep using the mihomo core.";

  static String m90(percent) => "Downloading sing-box… ${percent}%";

  static String m91(count) => "Unsupported group types ×${count}";

  static String m92(count) => "Groups with no usable member ×${count}";

  static String m93(count) => "Unusable nodes ×${count}";

  static String m94(count) => "Other untranslated items ×${count}";

  static String m95(entries) =>
      "Node protocols not supported by sing-box: ${entries}";

  static String m96(count) => "REJECT members skipped ×${count}";

  static String m97(count) => "Rules not translated ×${count}";

  static String m98(version, path) =>
      "App-managed binary (version ${version}): ${path}";

  static String m99(code) => "Unknown sing-box message (${code})";

  static String m100(port, pid) =>
      "Port ${port} is still held by a leftover sing-box from the previous run (PID ${pid}); sing-box was not started";

  static String m101(port, name, pid) =>
      "Port ${port} is still held by ${name} (PID ${pid}); sing-box was not started";

  static String m102(port, pid) =>
      "Port ${port} is still held by this app\'s mihomo core process (PID ${pid}); sing-box was not started";

  static String m103(port) =>
      "Port ${port} is still held by another program (owner unknown); sing-box was not started";

  static String m104(port, pid) =>
      "Port ${port} is still held by an unknown program (PID ${pid}); sing-box was not started";

  static String m105(code) =>
      "sing-box exited unexpectedly (exit code ${code})";

  static String m106(port) =>
      "sing-box is running, system proxy 127.0.0.1:${port} (native config passed through)";

  static String m107(port) =>
      "sing-box is running (Android TUN, native config passed through, panel 127.0.0.1:${port})";

  static String m108(port) =>
      "sing-box is running, system proxy 127.0.0.1:${port}";

  static String m109(port) =>
      "sing-box is running (Android TUN, panel 127.0.0.1:${port})";

  static String m110(port) =>
      "sing-box is running, system proxy 127.0.0.1:${port}";

  static String m111(count) =>
      " (${count} rules or nodes were not translated; see the export notes)";

  static String m112(label) => "${label} must be a single item";

  static String m113(mbps) => "↓ ${mbps} Mbps · single connection";

  static String m114(format, count) => "Detected: ${format}, ${count} node(s)";

  static String m115(error) =>
      "Subscription download failed: ${error}. Please check the link and the network, then try again.";

  static String m116(error) =>
      "Export failed: ${error}. Please make sure the destination is writable, then try again.";

  static String m117(uri) => "sing-box configuration saved to ${uri}";

  static String m118(error) =>
      "Import failed: ${error}. Please check the config and try again. If it still fails, check the logs.";

  static String m119(error) =>
      "Could not read the file: ${error}. Please make sure the file has not been moved or locked, then choose it again.";

  static String m120(error) =>
      "Could not parse: ${error}. Please check that the content is complete and correctly formatted, then try again.";

  static String m121(items) => ", skipped: ${items}";

  static String m122(items) => ", unsupported: ${items}";

  static String m123(items) => ", not translated: ${items}";

  static String m124(label) => "${label} must be a URL";

  static String m125(count) =>
      "${Intl.plural(count, one: '1 year ago', other: '${count} years ago')}";

  static String m126(count) => "${Intl.plural(count, other: '${count}y ago')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "about": MessageLookupByLibrary.simpleMessage("About"),
    "accessControl": MessageLookupByLibrary.simpleMessage("Access control"),
    "accessControlAllowDesc": MessageLookupByLibrary.simpleMessage(
      "Only selected apps go through the VPN",
    ),
    "accessControlDisabledDesc": MessageLookupByLibrary.simpleMessage(
      "App access control is disabled",
    ),
    "accessControlNotAllowDesc": MessageLookupByLibrary.simpleMessage(
      "Selected apps are excluded from the VPN",
    ),
    "accessControlSettings": MessageLookupByLibrary.simpleMessage(
      "Access control settings",
    ),
    "accessListOnlyNote": MessageLookupByLibrary.simpleMessage(
      "Affects only the app list on this page.",
    ),
    "account": MessageLookupByLibrary.simpleMessage("Account"),
    "action": MessageLookupByLibrary.simpleMessage("Action"),
    "actionDelayTest": MessageLookupByLibrary.simpleMessage("Test all delays"),
    "actionDelayTesting": MessageLookupByLibrary.simpleMessage(
      "Testing delays…",
    ),
    "actionDirectMode": MessageLookupByLibrary.simpleMessage("Direct mode"),
    "actionGlobalMode": MessageLookupByLibrary.simpleMessage("Global mode"),
    "actionMode": MessageLookupByLibrary.simpleMessage("Switch mode"),
    "actionProxy": MessageLookupByLibrary.simpleMessage("System proxy"),
    "actionRuleMode": MessageLookupByLibrary.simpleMessage("Rule mode"),
    "actionStart": MessageLookupByLibrary.simpleMessage("Start/Stop"),
    "actionTun": MessageLookupByLibrary.simpleMessage("TUN"),
    "actionUpdateProfiles": MessageLookupByLibrary.simpleMessage(
      "Update profiles",
    ),
    "actionView": MessageLookupByLibrary.simpleMessage("Show/Hide"),
    "add": MessageLookupByLibrary.simpleMessage("Add"),
    "addOverrideEntry": MessageLookupByLibrary.simpleMessage(
      "Add override entry",
    ),
    "addProfile": MessageLookupByLibrary.simpleMessage("Add profile"),
    "addRule": MessageLookupByLibrary.simpleMessage("Add rule"),
    "addSsid": MessageLookupByLibrary.simpleMessage("Add SSID"),
    "additionalParameters": MessageLookupByLibrary.simpleMessage(
      "Additional parameters",
    ),
    "additionalPrefix": MessageLookupByLibrary.simpleMessage("Name prefix"),
    "additionalSuffix": MessageLookupByLibrary.simpleMessage("Name suffix"),
    "address": MessageLookupByLibrary.simpleMessage("Address"),
    "advanced": MessageLookupByLibrary.simpleMessage("Advanced"),
    "ageEncryptedProfile": MessageLookupByLibrary.simpleMessage(
      "Encrypted profile",
    ),
    "ageSecretKey": MessageLookupByLibrary.simpleMessage("Age secret key"),
    "ageSecretKeyRequiredTip": MessageLookupByLibrary.simpleMessage(
      "This profile is encrypted with age and needs an age secret key to decrypt",
    ),
    "agree": MessageLookupByLibrary.simpleMessage("Agree"),
    "allowBypass": MessageLookupByLibrary.simpleMessage(
      "Allow apps to bypass VPN",
    ),
    "allowLan": MessageLookupByLibrary.simpleMessage("Allow LAN"),
    "allowedIps": MessageLookupByLibrary.simpleMessage("Allowed IPs"),
    "androidSingBoxRuntimeStatus": MessageLookupByLibrary.simpleMessage(
      "Android sing-box VPN runtime",
    ),
    "answers": MessageLookupByLibrary.simpleMessage("Answers"),
    "app": MessageLookupByLibrary.simpleMessage("App"),
    "appAccessControl": MessageLookupByLibrary.simpleMessage(
      "App access control",
    ),
    "appendSystemDns": MessageLookupByLibrary.simpleMessage(
      "Append system DNS",
    ),
    "authorize": MessageLookupByLibrary.simpleMessage("Authorize"),
    "authorized": MessageLookupByLibrary.simpleMessage("Authorized"),
    "auto": MessageLookupByLibrary.simpleMessage("Auto"),
    "autoCheckUpdate": MessageLookupByLibrary.simpleMessage(
      "Auto check for updates",
    ),
    "autoCloseConnections": MessageLookupByLibrary.simpleMessage(
      "Auto close connections",
    ),
    "autoCloseConnectionsDesc": MessageLookupByLibrary.simpleMessage(
      "Auto close connections drops open connections when you switch proxies.",
    ),
    "autoLaunch": MessageLookupByLibrary.simpleMessage("Auto launch"),
    "autoRun": MessageLookupByLibrary.simpleMessage("Auto run"),
    "autoRunDesc": MessageLookupByLibrary.simpleMessage(
      "Auto run starts the proxy when the app opens.",
    ),
    "autoUpdate": MessageLookupByLibrary.simpleMessage("Auto update"),
    "autoUpdateInterval": MessageLookupByLibrary.simpleMessage(
      "Auto-update interval",
    ),
    "back": MessageLookupByLibrary.simpleMessage("Back"),
    "backup": MessageLookupByLibrary.simpleMessage("Backup"),
    "backupAndRestore": MessageLookupByLibrary.simpleMessage(
      "Backup and restore",
    ),
    "backupFromNewerVersion": MessageLookupByLibrary.simpleMessage(
      "This backup comes from a newer version of the app. Update the app before restoring it",
    ),
    "backupSuccess": MessageLookupByLibrary.simpleMessage("Backup successful"),
    "basicInfo": MessageLookupByLibrary.simpleMessage("Basic info"),
    "batchAdd": MessageLookupByLibrary.simpleMessage("Batch add"),
    "batchImport": MessageLookupByLibrary.simpleMessage("Batch import"),
    "batchLinkInputTip": MessageLookupByLibrary.simpleMessage(
      "One link per line",
    ),
    "batchListInputTip": MessageLookupByLibrary.simpleMessage(
      "One item per line, or separated by commas",
    ),
    "batchMapInputTip": MessageLookupByLibrary.simpleMessage(
      "One entry per line: key, a space, then value",
    ),
    "batchPreviewTip": m0,
    "batchUrlInputTip": MessageLookupByLibrary.simpleMessage(
      "One URL per line",
    ),
    "batteryOptimizationDesc": MessageLookupByLibrary.simpleMessage(
      "Ignore battery optimization keeps the app running in the background.",
    ),
    "binaryPathLabel": m1,
    "blacklistMode": MessageLookupByLibrary.simpleMessage("Blacklist mode"),
    "brightness": MessageLookupByLibrary.simpleMessage("Brightness"),
    "bypassDomain": MessageLookupByLibrary.simpleMessage("Bypass domains"),
    "bypassDomainDesc": MessageLookupByLibrary.simpleMessage(
      "Bypass domains apply only while the system proxy is on.",
    ),
    "bypassPrivateRoute": MessageLookupByLibrary.simpleMessage(
      "Bypass private addresses",
    ),
    "bypassPrivateRouteDesc": MessageLookupByLibrary.simpleMessage(
      "With Bypass private addresses on, LAN, loopback and multicast addresses skip TUN.",
    ),
    "cache": MessageLookupByLibrary.simpleMessage("Cache"),
    "cacheAlgorithm": MessageLookupByLibrary.simpleMessage("Cache algorithm"),
    "cacheCorrupt": MessageLookupByLibrary.simpleMessage(
      "The cache is corrupted. Clear it?",
    ),
    "cacheMaxSize": MessageLookupByLibrary.simpleMessage("Cache size"),
    "cameraPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "Allow camera access in system settings to scan QR codes, or choose a QR code image from the album.",
    ),
    "cameraPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "Camera permission required",
    ),
    "cameraUnavailable": MessageLookupByLibrary.simpleMessage(
      "Camera unavailable",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "cancelSelectAll": MessageLookupByLibrary.simpleMessage("Deselect all"),
    "changeModeFailedTip": MessageLookupByLibrary.simpleMessage(
      "Failed to switch mode; the previous mode is still in effect. Please make sure the core is running, then try again.",
    ),
    "changeProxyFailedTip": MessageLookupByLibrary.simpleMessage(
      "Failed to switch proxy; the previous selection has been restored. Please make sure the core is running, then try again.",
    ),
    "changelogBreaking": MessageLookupByLibrary.simpleMessage(
      "Breaking changes",
    ),
    "changelogFeatures": MessageLookupByLibrary.simpleMessage("New features"),
    "changelogFixes": MessageLookupByLibrary.simpleMessage("Bug fixes"),
    "changelogPerformance": MessageLookupByLibrary.simpleMessage("Performance"),
    "changelogReverts": MessageLookupByLibrary.simpleMessage("Reverts"),
    "checkCertificate": MessageLookupByLibrary.simpleMessage(
      "Verify TLS certificates",
    ),
    "checkCertificateDesc": MessageLookupByLibrary.simpleMessage(
      "With TLS verification off, subscriptions and backups are open to man-in-the-middle attacks.",
    ),
    "checkUpdate": MessageLookupByLibrary.simpleMessage("Check for updates"),
    "checkUpdateError": MessageLookupByLibrary.simpleMessage(
      "The app is already up to date",
    ),
    "checkUpdateFailedTip": MessageLookupByLibrary.simpleMessage(
      "Could not reach GitHub to check for updates. Check your connection and try again.",
    ),
    "cipher": MessageLookupByLibrary.simpleMessage("Cipher"),
    "clearData": MessageLookupByLibrary.simpleMessage("Clear data"),
    "clearDataAndExitTip": MessageLookupByLibrary.simpleMessage(
      "This deletes all profiles, settings, and local data, then closes the app. Open it again to start fresh.",
    ),
    "clearDataFailed": m2,
    "clearSearch": MessageLookupByLibrary.simpleMessage("Clear search"),
    "clientFingerprint": MessageLookupByLibrary.simpleMessage(
      "Client fingerprint",
    ),
    "clipboardExport": MessageLookupByLibrary.simpleMessage(
      "Export to clipboard",
    ),
    "clipboardImport": MessageLookupByLibrary.simpleMessage(
      "Import from clipboard",
    ),
    "clipboardWriteFailed": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t copy to the clipboard. The selection may be too large. Please select less content and try again.",
    ),
    "close": MessageLookupByLibrary.simpleMessage("Close"),
    "closeConnections": MessageLookupByLibrary.simpleMessage(
      "Close connections",
    ),
    "color": MessageLookupByLibrary.simpleMessage("Color"),
    "columns": MessageLookupByLibrary.simpleMessage("Columns"),
    "compact": MessageLookupByLibrary.simpleMessage("Compact"),
    "confirm": MessageLookupByLibrary.simpleMessage("Confirm"),
    "confirmClearAllData": MessageLookupByLibrary.simpleMessage(
      "Clear all data? This deletes every profile, setting, and local data, then closes the app. It cannot be undone.",
    ),
    "confirmExitWindow": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to exit the current window?",
    ),
    "congestionController": MessageLookupByLibrary.simpleMessage(
      "TCP congestion control",
    ),
    "congestionControllerDesc": MessageLookupByLibrary.simpleMessage(
      "TCP congestion control works only with the mips stack.",
    ),
    "connected": MessageLookupByLibrary.simpleMessage("Connected"),
    "connecting": MessageLookupByLibrary.simpleMessage("Connecting…"),
    "connection": MessageLookupByLibrary.simpleMessage("Connection"),
    "connectionFailed": MessageLookupByLibrary.simpleMessage(
      "Connection failed",
    ),
    "connectionStats": MessageLookupByLibrary.simpleMessage("Connection stats"),
    "connections": MessageLookupByLibrary.simpleMessage("Connections"),
    "content": MessageLookupByLibrary.simpleMessage("Content"),
    "copy": MessageLookupByLibrary.simpleMessage("Copy"),
    "copyEnvVar": MessageLookupByLibrary.simpleMessage(
      "Copy environment variables",
    ),
    "copyLink": MessageLookupByLibrary.simpleMessage("Copy link"),
    "copySuccess": MessageLookupByLibrary.simpleMessage("Copied successfully"),
    "core": MessageLookupByLibrary.simpleMessage("Core"),
    "coreBlockedByPolicyTip": m3,
    "coreBlockedBySmartAppControlTip": MessageLookupByLibrary.simpleMessage(
      "Windows Smart App Control blocked VesselCore.exe because it is not signed. Open Windows Security → App & browser control → Smart App Control settings, choose Off, then start Vessel again. Smart App Control cannot be turned back on without reinstalling Windows.",
    ),
    "coreIpv6": MessageLookupByLibrary.simpleMessage("Core IPv6"),
    "coreNotConnectedTip": MessageLookupByLibrary.simpleMessage(
      "The core is not connected. Start the core and try again.",
    ),
    "coreNotRunning": m4,
    "coreStatus": MessageLookupByLibrary.simpleMessage("Core status"),
    "coreSwitchAdminRequired": MessageLookupByLibrary.simpleMessage(
      "TUN is enabled, which needs administrator rights. Run the app as administrator, then switch again.",
    ),
    "coreSwitchApplyFailed": MessageLookupByLibrary.simpleMessage(
      "The core started, but the current profile could not be applied. Try again in a moment.",
    ),
    "coreSwitchApplyFailedRestored": m5,
    "coreSwitchApplying": MessageLookupByLibrary.simpleMessage(
      "Applying the current profile…",
    ),
    "coreSwitchBinaryUnavailable": MessageLookupByLibrary.simpleMessage(
      "The sing-box binary could not be downloaded, so the switch was cancelled. Check the network and retry, or place sing-box.exe manually as described.",
    ),
    "coreSwitchChannelUnavailable": MessageLookupByLibrary.simpleMessage(
      "The sing-box service channel is unavailable, so the switch was cancelled. Restart the app, then try again.",
    ),
    "coreSwitchCheckUnresponsive": MessageLookupByLibrary.simpleMessage(
      "The sing-box service did not answer the configuration check, so the switch was cancelled. This does not mean the profile is invalid; wait a moment, then try again.",
    ),
    "coreSwitchFailed": MessageLookupByLibrary.simpleMessage(
      "The switch failed. The previous core is unchanged; try again in a moment.",
    ),
    "coreSwitchFailureDetail": m6,
    "coreSwitchNoProfile": MessageLookupByLibrary.simpleMessage(
      "No profile is selected. Pick a profile on the Profiles page first, then switch the core.",
    ),
    "coreSwitchNotRenderable": m7,
    "coreSwitchPlatformUnsupported": MessageLookupByLibrary.simpleMessage(
      "This platform does not support switching to sing-box. Please keep using the mihomo core.",
    ),
    "coreSwitchProfileUnreadable": MessageLookupByLibrary.simpleMessage(
      "The current profile is empty or cannot be read. Check the profile, then try again.",
    ),
    "coreSwitchRestoring": MessageLookupByLibrary.simpleMessage(
      "Switch failed. Restoring the previous core…",
    ),
    "coreSwitchRollbackFailed": MessageLookupByLibrary.simpleMessage(
      "The switch failed, and the previous core could not be restarted either. Start a core manually on the dashboard.",
    ),
    "coreSwitchStartFailed": m8,
    "coreSwitchStartFailedRestored": m9,
    "coreSwitchStarting": m10,
    "coreSwitchStopFailed": MessageLookupByLibrary.simpleMessage(
      "The current core could not be stopped, so the switch was cancelled. Try again in a moment, or stop the core on the dashboard first.",
    ),
    "coreSwitchStopping": MessageLookupByLibrary.simpleMessage(
      "Stopping the current core…",
    ),
    "coreSwitchTitle": MessageLookupByLibrary.simpleMessage("Core switching"),
    "country": MessageLookupByLibrary.simpleMessage("Region"),
    "crashDetected": MessageLookupByLibrary.simpleMessage("Crash detected"),
    "crashDetectedTip": m11,
    "create": MessageLookupByLibrary.simpleMessage("Create"),
    "createProfileFromUrlTip": m12,
    "currentExit": MessageLookupByLibrary.simpleMessage("Current exit"),
    "custom": MessageLookupByLibrary.simpleMessage("Custom"),
    "customIssueCoreRejected": m13,
    "customIssueDialerLoop": m14,
    "customIssueDuplicateName": m15,
    "customIssueEmptyName": MessageLookupByLibrary.simpleMessage(
      "The name is empty",
    ),
    "customIssueGroupLoop": m16,
    "customIssueInvalidEmptyFallback": m17,
    "customIssueInvalidFilter": m18,
    "customIssueMissingDialer": m19,
    "customIssueMissingProviders": m20,
    "customIssueMissingProxies": m21,
    "customIssueNoProxySource": MessageLookupByLibrary.simpleMessage(
      "No proxies or proxy providers are selected, so the core rejects this group",
    ),
    "customIssueReservedName": m22,
    "cut": MessageLookupByLibrary.simpleMessage("Cut"),
    "dark": MessageLookupByLibrary.simpleMessage("Dark"),
    "dashboard": MessageLookupByLibrary.simpleMessage("Dashboard"),
    "databaseWriteFailedTip": MessageLookupByLibrary.simpleMessage(
      "Failed to save the change; it has been rolled back. Please try again later. If it keeps happening, restart the app and try again.",
    ),
    "daysAgo": m23,
    "daysAgoShort": m24,
    "defaultSelected": MessageLookupByLibrary.simpleMessage(
      "Default selection",
    ),
    "defaultText": MessageLookupByLibrary.simpleMessage("Default"),
    "delay": MessageLookupByLibrary.simpleMessage("Delay"),
    "delayFailed": MessageLookupByLibrary.simpleMessage("Failed"),
    "delayStabilityFailures": m25,
    "delayStabilityRecent": m26,
    "delayTest": MessageLookupByLibrary.simpleMessage("Delay test"),
    "delete": MessageLookupByLibrary.simpleMessage("Delete"),
    "deleteMultipTip": m27,
    "deleteSsidsTip": m28,
    "deleteTip": m29,
    "desc": MessageLookupByLibrary.simpleMessage(
      "A multi-platform proxy client based on ClashMeta, simple and easy to use, open-source and ad-free.",
    ),
    "destination": MessageLookupByLibrary.simpleMessage("Destination"),
    "destinationGeoIP": MessageLookupByLibrary.simpleMessage(
      "Destination GeoIP",
    ),
    "destinationIPASN": MessageLookupByLibrary.simpleMessage(
      "Destination IP ASN",
    ),
    "details": m30,
    "detectionTip": MessageLookupByLibrary.simpleMessage(
      "Relies on a third-party API; for reference only",
    ),
    "developerMode": MessageLookupByLibrary.simpleMessage("Data maintenance"),
    "dialerProxy": MessageLookupByLibrary.simpleMessage("Dialer proxy"),
    "dialerProxyLoopStopped": m31,
    "direct": MessageLookupByLibrary.simpleMessage("Direct"),
    "disableIcmpForwarding": MessageLookupByLibrary.simpleMessage(
      "Disable ICMP forwarding",
    ),
    "disableIcmpForwardingDesc": MessageLookupByLibrary.simpleMessage(
      "With ICMP forwarding disabled, TUN answers ping itself, so ping no longer shows the real latency.",
    ),
    "disableKeepAlive": MessageLookupByLibrary.simpleMessage(
      "Disable TCP keep-alive",
    ),
    "disableUDP": MessageLookupByLibrary.simpleMessage("Disable UDP"),
    "disabled": MessageLookupByLibrary.simpleMessage("Disabled"),
    "discardChanges": MessageLookupByLibrary.simpleMessage(
      "Discard the changes?",
    ),
    "disclaimer": MessageLookupByLibrary.simpleMessage("Disclaimer"),
    "disclaimerAcceptContent": MessageLookupByLibrary.simpleMessage(
      "By installing, copying, or using the Software, you are deemed to have read and agreed to this entire statement. If you disagree with any of its terms, stop using and uninstall the Software immediately.",
    ),
    "disclaimerAcceptTitle": MessageLookupByLibrary.simpleMessage("Acceptance"),
    "disclaimerAcknowledgeLabel": MessageLookupByLibrary.simpleMessage(
      "I have read and understand this statement",
    ),
    "disclaimerAcknowledgeTip": MessageLookupByLibrary.simpleMessage(
      "To confirm you understand, read the following statement and check the box below:",
    ),
    "disclaimerAcknowledgeTitle": MessageLookupByLibrary.simpleMessage(
      "Confirm the statement",
    ),
    "disclaimerChangesContent": MessageLookupByLibrary.simpleMessage(
      "The developers may revise this statement with any release, and the revision takes effect when that release is published. Continuing to use the Software after updating means you accept the revised statement.",
    ),
    "disclaimerChangesTitle": MessageLookupByLibrary.simpleMessage(
      "Changes to this statement",
    ),
    "disclaimerDesc": MessageLookupByLibrary.simpleMessage(
      "Before using Vessel (\"the Software\"), please read this statement carefully and make sure you understand all of it. Tapping \"Agree\" means you have read, understood, and accept every term below. If you do not agree, tap \"Exit\" and stop using the Software.",
    ),
    "disclaimerLiabilityContent": MessageLookupByLibrary.simpleMessage(
      "To the maximum extent permitted by applicable law, neither the developers nor any contributor shall be liable for any direct, indirect, incidental, special, punitive, or consequential damages arising from the use of or inability to use the Software, including but not limited to data loss, device damage, network failures, business interruption, lost profits, or any resulting legal dispute, even if advised of the possibility of such damages.",
    ),
    "disclaimerLiabilityTitle": MessageLookupByLibrary.simpleMessage(
      "Limitation of liability",
    ),
    "disclaimerLicenseContent": MessageLookupByLibrary.simpleMessage(
      "The Software is open source under the GPL-3.0 license. You may use, modify, and distribute it freely as long as you comply with that license, which requires derivative works to be released under GPL-3.0 as well and the original copyright notices to be kept.\n\nThird-party components in the Software, including the Clash.Meta core, follow their own licenses. The original authors are not responsible for any issue arising from modified or redistributed versions.",
    ),
    "disclaimerLicenseTitle": MessageLookupByLibrary.simpleMessage(
      "Open-source license",
    ),
    "disclaimerNoServiceStatement": MessageLookupByLibrary.simpleMessage(
      "The Software itself does not provide any proxy server, node, subscription, or network access service, and has no partnership, agency, or guarantee relationship with any provider of such services.",
    ),
    "disclaimerPrivacyContent": MessageLookupByLibrary.simpleMessage(
      "The Software does not collect or upload your subscription URLs, node details, configuration content, visited websites, connection records, traffic content, or logs. This data stays on your device and the developers have no access to it.\n\nThe Software only reaches the network when you use a feature that needs it, such as fetching the subscription URL you provided when updating a profile, or contacting GitHub when checking for updates.\n\nThe Software includes no analytics or crash reporting service on any platform.",
    ),
    "disclaimerPrivacyTitle": MessageLookupByLibrary.simpleMessage(
      "Data collection and privacy",
    ),
    "disclaimerResponsibilityContent": MessageLookupByLibrary.simpleMessage(
      "You are responsible for making sure that using the Software is lawful where you live, and you alone bear the legal responsibility for everything you do with it and its consequences.\n\nThe subscriptions, nodes, and configurations you import are your own choice. Whether their source is lawful, their content is safe, and their service is reliable is a matter between you and their providers.",
    ),
    "disclaimerResponsibilityTitle": MessageLookupByLibrary.simpleMessage(
      "Your responsibility",
    ),
    "disclaimerRestateHint": MessageLookupByLibrary.simpleMessage(
      "Enter the statement above",
    ),
    "disclaimerRestateMismatch": MessageLookupByLibrary.simpleMessage(
      "Does not match the statement",
    ),
    "disclaimerRestateTip": MessageLookupByLibrary.simpleMessage(
      "To confirm you understand, enter the following statement in full in the field below:",
    ),
    "disclaimerRestateTitle": MessageLookupByLibrary.simpleMessage(
      "Restate the statement",
    ),
    "disclaimerSoftwareContent": MessageLookupByLibrary.simpleMessage(
      "The Software is an open-source network proxy client built on the Clash.Meta (mihomo) core. It only provides local tooling such as configuration management, rule-based routing, and traffic forwarding.",
    ),
    "disclaimerSoftwareTitle": MessageLookupByLibrary.simpleMessage(
      "Nature of the software",
    ),
    "disclaimerThirdPartyContent": MessageLookupByLibrary.simpleMessage(
      "Subscription links, configuration files, rule sets, scripts, external resources, and external links are all provided by third parties. The developers cannot and do not review or guarantee their legality, accuracy, security, or availability.\n\nAny data leak, financial loss, account ban, or other loss caused by third-party content is to be settled between you and the third party; the developers bear no responsibility for it.",
    ),
    "disclaimerThirdPartyTitle": MessageLookupByLibrary.simpleMessage(
      "Third-party content",
    ),
    "disclaimerUsageContent": MessageLookupByLibrary.simpleMessage(
      "The Software is intended only for non-commercial uses such as learning, exchange, and technical research. Using it for any commercial purpose is strictly prohibited, including but not limited to paid distribution, bundled sales, use as part of a commercial service, or doing business in the name of the Software. Any commercial activity is unrelated to the Software and its developers.\n\nUsing the Software for anything that violates the laws and regulations of your country or region is strictly prohibited, including but not limited to bypassing lawfully imposed network access restrictions, spreading illegal content, launching network attacks, or infringing the lawful rights of others.",
    ),
    "disclaimerUsageTitle": MessageLookupByLibrary.simpleMessage(
      "Restrictions on use",
    ),
    "disclaimerWarrantyContent": MessageLookupByLibrary.simpleMessage(
      "The Software is provided \"as is\" and \"as available\", without warranty of any kind, express or implied, including but not limited to warranties of merchantability, fitness for a particular purpose, non-infringement, uninterrupted availability, freedom from errors, or freedom from security vulnerabilities.\n\nThe developers do not guarantee that the Software will meet your needs or that it will run without interruption or error.",
    ),
    "disclaimerWarrantyTitle": MessageLookupByLibrary.simpleMessage(
      "No warranty",
    ),
    "disconnected": MessageLookupByLibrary.simpleMessage("Disconnected"),
    "disconnecting": MessageLookupByLibrary.simpleMessage("Disconnecting…"),
    "discoverNewVersion": MessageLookupByLibrary.simpleMessage(
      "New version found",
    ),
    "dnsHijackDesc": MessageLookupByLibrary.simpleMessage(
      "Without this entry, TUN hijacks every DNS query to port 53 (any:53).",
    ),
    "dnsHijacking": MessageLookupByLibrary.simpleMessage("DNS hijacking"),
    "dnsMode": MessageLookupByLibrary.simpleMessage("DNS mode"),
    "dnsOverrideDesc": MessageLookupByLibrary.simpleMessage(
      "Entries added here replace the DNS of every URL and file profile; anything not added keeps the profile\'s own setting. Custom profiles set their DNS in their content.",
    ),
    "dnsQueries": MessageLookupByLibrary.simpleMessage("DNS queries"),
    "domain": MessageLookupByLibrary.simpleMessage("Domain"),
    "done": MessageLookupByLibrary.simpleMessage("Done"),
    "download": MessageLookupByLibrary.simpleMessage("Download"),
    "downloadViaRoute": m32,
    "downloadingSingBox": MessageLookupByLibrary.simpleMessage(
      "Downloading sing-box…",
    ),
    "duration": MessageLookupByLibrary.simpleMessage("Duration"),
    "edit": MessageLookupByLibrary.simpleMessage("Edit"),
    "editRule": MessageLookupByLibrary.simpleMessage("Edit rule"),
    "editSsid": MessageLookupByLibrary.simpleMessage("Edit SSID"),
    "editorUnavailable": MessageLookupByLibrary.simpleMessage(
      "Editor unavailable",
    ),
    "elapsed": MessageLookupByLibrary.simpleMessage("Took"),
    "emptyFallback": MessageLookupByLibrary.simpleMessage("Empty fallback"),
    "emptyTip": m33,
    "en": MessageLookupByLibrary.simpleMessage("English"),
    "enabled": MessageLookupByLibrary.simpleMessage("Enabled"),
    "entries": MessageLookupByLibrary.simpleMessage(" entries"),
    "error": MessageLookupByLibrary.simpleMessage("Error"),
    "errorDetails": MessageLookupByLibrary.simpleMessage("Error details"),
    "es": MessageLookupByLibrary.simpleMessage("Spanish"),
    "exclude": MessageLookupByLibrary.simpleMessage("Hide from recent tasks"),
    "excludeDstPort": MessageLookupByLibrary.simpleMessage(
      "Excluded destination ports",
    ),
    "excludeDstPortDesc": MessageLookupByLibrary.simpleMessage(
      "Traffic to excluded destination ports skips TUN.",
    ),
    "excludeFilter": MessageLookupByLibrary.simpleMessage("Exclude filter"),
    "excludeInterface": MessageLookupByLibrary.simpleMessage(
      "Excluded interfaces",
    ),
    "excludeInterfaceDesc": MessageLookupByLibrary.simpleMessage(
      "Traffic arriving on excluded interfaces, such as docker0, skips TUN.",
    ),
    "excludeSrcPort": MessageLookupByLibrary.simpleMessage(
      "Excluded source ports",
    ),
    "excludeSrcPortDesc": MessageLookupByLibrary.simpleMessage(
      "Traffic from excluded source ports skips TUN.",
    ),
    "excludeSsids": MessageLookupByLibrary.simpleMessage("Exclude SSIDs"),
    "excludeSsidsDesc": MessageLookupByLibrary.simpleMessage(
      "When connected to Wi-Fi with an excluded SSID, the app\'s running state switches automatically.",
    ),
    "excludeUid": MessageLookupByLibrary.simpleMessage("Excluded user IDs"),
    "excludeUidDesc": MessageLookupByLibrary.simpleMessage(
      "Traffic from processes of excluded user IDs skips TUN.",
    ),
    "existsTip": m34,
    "exit": MessageLookupByLibrary.simpleMessage("Exit"),
    "exitFullScreen": MessageLookupByLibrary.simpleMessage("Exit full screen"),
    "expectedStatus": MessageLookupByLibrary.simpleMessage("Expected status"),
    "expireTime": MessageLookupByLibrary.simpleMessage("Expiration time"),
    "exportFile": MessageLookupByLibrary.simpleMessage("Export file"),
    "exportLogs": MessageLookupByLibrary.simpleMessage("Export logs"),
    "exportSuccess": MessageLookupByLibrary.simpleMessage("Export successful"),
    "externalController": MessageLookupByLibrary.simpleMessage(
      "External controller",
    ),
    "externalControllerDesc": MessageLookupByLibrary.simpleMessage(
      "The external controller lets you control the core on port 9090.",
    ),
    "externalControllerSecret": MessageLookupByLibrary.simpleMessage(
      "External controller secret",
    ),
    "externalLink": MessageLookupByLibrary.simpleMessage("External link"),
    "extraLarge": MessageLookupByLibrary.simpleMessage("Extra large"),
    "failedCount": m35,
    "failedItem": m36,
    "fakeipFilter": MessageLookupByLibrary.simpleMessage("Fake-IP filter"),
    "fakeipFilterMode": MessageLookupByLibrary.simpleMessage(
      "Fake-IP filter mode",
    ),
    "fakeipFilterModeDesc": MessageLookupByLibrary.simpleMessage(
      "In Fake-IP filter mode, blacklist excludes matches, whitelist fakes only matches, and rule matches as rules.",
    ),
    "fakeipRange": MessageLookupByLibrary.simpleMessage("Fake-IP range"),
    "fakeipRange6": MessageLookupByLibrary.simpleMessage(
      "Fake-IP range (IPv6)",
    ),
    "fakeipTtl": MessageLookupByLibrary.simpleMessage("Fake-IP TTL"),
    "fallbackFilter": MessageLookupByLibrary.simpleMessage("Fallback filter"),
    "file": MessageLookupByLibrary.simpleMessage("File"),
    "fileDesc": MessageLookupByLibrary.simpleMessage(
      "Upload a profile file directly",
    ),
    "fileIsUpdate": MessageLookupByLibrary.simpleMessage(
      "The file has been modified. Save the changes?",
    ),
    "filter": MessageLookupByLibrary.simpleMessage("Filter"),
    "filters": MessageLookupByLibrary.simpleMessage("Filters"),
    "findProcessMode": MessageLookupByLibrary.simpleMessage("Find process"),
    "firstRunImportHint": MessageLookupByLibrary.simpleMessage(
      "First step: import a subscription link or a config file.",
    ),
    "followSystem": MessageLookupByLibrary.simpleMessage("Follow system"),
    "fontSize": MessageLookupByLibrary.simpleMessage("Size"),
    "forceDnsMapping": MessageLookupByLibrary.simpleMessage(
      "Force DNS mapping",
    ),
    "forceDomain": MessageLookupByLibrary.simpleMessage("Force domains"),
    "forceRestartCoreTip": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to force restart the core?",
    ),
    "fr": MessageLookupByLibrary.simpleMessage("French"),
    "general": MessageLookupByLibrary.simpleMessage("General"),
    "geoResources": MessageLookupByLibrary.simpleMessage("Geo"),
    "geoSkipped": m37,
    "geoUpdated": m38,
    "geodataLoader": MessageLookupByLibrary.simpleMessage(
      "Geo low-memory mode",
    ),
    "global": MessageLookupByLibrary.simpleMessage("Global"),
    "go": MessageLookupByLibrary.simpleMessage("Go"),
    "goDownload": MessageLookupByLibrary.simpleMessage("Download"),
    "grid": MessageLookupByLibrary.simpleMessage("Grid"),
    "hasCacheChange": MessageLookupByLibrary.simpleMessage(
      "Cache the changes?",
    ),
    "healthCheck": MessageLookupByLibrary.simpleMessage("Health check"),
    "helperCorruptTip": MessageLookupByLibrary.simpleMessage(
      "Helper service unavailable; TUN mode cannot be enabled. Reinstall Vessel to restore it.",
    ),
    "hex": MessageLookupByLibrary.simpleMessage("Hex"),
    "hideIp": MessageLookupByLibrary.simpleMessage("Hide IP"),
    "hidePassword": MessageLookupByLibrary.simpleMessage("Hide password"),
    "hideTimeoutProxies": MessageLookupByLibrary.simpleMessage(
      "Hide timed-out proxies",
    ),
    "hideTimeoutProxiesDesc": MessageLookupByLibrary.simpleMessage(
      "Leave out proxies whose last delay test timed out",
    ),
    "hopInterval": MessageLookupByLibrary.simpleMessage("Hop interval"),
    "host": MessageLookupByLibrary.simpleMessage("Host"),
    "hours": MessageLookupByLibrary.simpleMessage("hours"),
    "hoursAgo": m39,
    "hoursAgoShort": m40,
    "hue": MessageLookupByLibrary.simpleMessage("Hue"),
    "icon": MessageLookupByLibrary.simpleMessage("Icon"),
    "iconRecords": MessageLookupByLibrary.simpleMessage("Icon records"),
    "ignoreBatteryOptimization": MessageLookupByLibrary.simpleMessage(
      "Ignore battery optimization",
    ),
    "importFile": MessageLookupByLibrary.simpleMessage("Import from file"),
    "importFromLink": MessageLookupByLibrary.simpleMessage("Import from link"),
    "importingProfile": MessageLookupByLibrary.simpleMessage(
      "Importing profile…",
    ),
    "inUse": MessageLookupByLibrary.simpleMessage("In use"),
    "inbound": MessageLookupByLibrary.simpleMessage("Inbound"),
    "includeInterface": MessageLookupByLibrary.simpleMessage(
      "Included interfaces",
    ),
    "includeInterfaceDesc": MessageLookupByLibrary.simpleMessage(
      "Only traffic arriving on included interfaces goes through TUN, and excluded interfaces no longer apply.",
    ),
    "includeUid": MessageLookupByLibrary.simpleMessage("Included user IDs"),
    "includeUidDesc": MessageLookupByLibrary.simpleMessage(
      "Only traffic from processes of included user IDs goes through TUN.",
    ),
    "infiniteTime": MessageLookupByLibrary.simpleMessage("Never expires"),
    "init": MessageLookupByLibrary.simpleMessage("Init"),
    "initFailed": MessageLookupByLibrary.simpleMessage("Startup failed"),
    "initFailedTip": MessageLookupByLibrary.simpleMessage(
      "Vessel ran into an error while starting and can\'t continue. Copy the details to report the problem. If it keeps happening, clearing the data usually lets the app start again.",
    ),
    "initiator": MessageLookupByLibrary.simpleMessage("Initiator"),
    "inputRuleContent": MessageLookupByLibrary.simpleMessage(
      "Enter the rule content",
    ),
    "installedAppsPermissionDeniedMessage": MessageLookupByLibrary.simpleMessage(
      "The app list permission was denied, so installed apps cannot be listed. Please grant it manually in system settings.",
    ),
    "installedAppsPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "This system hides the installed app list until the permission is granted. Authorize it to configure the per-app proxy.",
    ),
    "installedAppsPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "App list permission required",
    ),
    "intelligentSelected": MessageLookupByLibrary.simpleMessage(
      "Smart selection",
    ),
    "interfaceName": MessageLookupByLibrary.simpleMessage("Interface name"),
    "interfaceNameDesc": MessageLookupByLibrary.simpleMessage(
      "Interface name is the network interface outbound connections use.",
    ),
    "interfaceNameMode": MessageLookupByLibrary.simpleMessage(
      "Outbound interface",
    ),
    "interfaceNameModeClear": MessageLookupByLibrary.simpleMessage("Clear"),
    "interfaceNameModeCustom": MessageLookupByLibrary.simpleMessage("Custom"),
    "interfaceNameModeFollow": MessageLookupByLibrary.simpleMessage(
      "Follow config",
    ),
    "internet": MessageLookupByLibrary.simpleMessage("Internet"),
    "interval": MessageLookupByLibrary.simpleMessage("Interval"),
    "invalidBackupFile": MessageLookupByLibrary.simpleMessage(
      "Invalid backup file. Please choose a backup file exported by this app and try again.",
    ),
    "invalidCidrContent": MessageLookupByLibrary.simpleMessage(
      "Enter an IP range in CIDR form such as 192.168.0.0/16",
    ),
    "invalidDscpContent": MessageLookupByLibrary.simpleMessage(
      "A DSCP mark cannot exceed 63",
    ),
    "invalidIconSet": MessageLookupByLibrary.simpleMessage(
      "Not a valid icon set",
    ),
    "invalidLinkTip": MessageLookupByLibrary.simpleMessage(
      "Not a subscription link or a proxy share link. Please paste a complete subscription or proxy share link and try again.",
    ),
    "invalidListenContent": MessageLookupByLibrary.simpleMessage(
      "Enter an address and port such as 0.0.0.0:1053",
    ),
    "invalidNetworkContent": MessageLookupByLibrary.simpleMessage(
      "Only tcp or udp is supported",
    ),
    "invalidPolicy": m41,
    "invalidProfileQrcode": MessageLookupByLibrary.simpleMessage(
      "This QR code doesn\'t contain a profile link. Please scan a QR code that contains a subscription or profile link, or import by link instead.",
    ),
    "invalidRangeContent": MessageLookupByLibrary.simpleMessage(
      "Enter numbers or ranges such as 80 or 8000-9000, separated by /",
    ),
    "invalidRuleSet": m42,
    "invalidSubRule": m43,
    "ipAddress": MessageLookupByLibrary.simpleMessage("IP address"),
    "ipAsn": MessageLookupByLibrary.simpleMessage("ASN"),
    "ipExit": MessageLookupByLibrary.simpleMessage("Exit"),
    "ipFlagAbuser": MessageLookupByLibrary.simpleMessage("Abuse history"),
    "ipFlagProxy": MessageLookupByLibrary.simpleMessage("Proxy"),
    "ipFlagTor": MessageLookupByLibrary.simpleMessage("Tor"),
    "ipFlagVpn": MessageLookupByLibrary.simpleMessage("VPN"),
    "ipFlags": MessageLookupByLibrary.simpleMessage("Flags"),
    "ipOrganization": MessageLookupByLibrary.simpleMessage("Organization"),
    "ipQualityFailed": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t determine the IP type",
    ),
    "ipQualityGood": MessageLookupByLibrary.simpleMessage("Good"),
    "ipQualityLevel": MessageLookupByLibrary.simpleMessage("Level"),
    "ipQualityNormal": MessageLookupByLibrary.simpleMessage("Normal"),
    "ipQualityRetry": MessageLookupByLibrary.simpleMessage("Check again"),
    "ipQualityRisky": MessageLookupByLibrary.simpleMessage("Risky"),
    "ipQualitySource": MessageLookupByLibrary.simpleMessage("Answered by"),
    "ipQualitySources": MessageLookupByLibrary.simpleMessage("Sources"),
    "ipSourceIpMismatch": MessageLookupByLibrary.simpleMessage(
      "Different outbound IP",
    ),
    "ipSourceNoType": MessageLookupByLibrary.simpleMessage("No type"),
    "ipSourceRateLimited": MessageLookupByLibrary.simpleMessage("Rate limited"),
    "ipType": MessageLookupByLibrary.simpleMessage("Type"),
    "ipTypeBusiness": MessageLookupByLibrary.simpleMessage("Business"),
    "ipTypeHosting": MessageLookupByLibrary.simpleMessage("Data center"),
    "ipTypeMobile": MessageLookupByLibrary.simpleMessage("Mobile network"),
    "ipTypeResidential": MessageLookupByLibrary.simpleMessage("Residential"),
    "ipVersion": MessageLookupByLibrary.simpleMessage("IP version"),
    "ipv6Desc": MessageLookupByLibrary.simpleMessage(
      "IPv6 traffic is received only while IPv6 is on.",
    ),
    "ipv6InboundDesc": MessageLookupByLibrary.simpleMessage(
      "With IPv6 on, the VPN allows IPv6 inbound.",
    ),
    "ipv6Timeout": MessageLookupByLibrary.simpleMessage("IPv6 timeout (ms)"),
    "itemsCount": m44,
    "ja": MessageLookupByLibrary.simpleMessage("Japanese"),
    "justNow": MessageLookupByLibrary.simpleMessage("Just now"),
    "keepAliveIdle": MessageLookupByLibrary.simpleMessage(
      "TCP keep-alive idle",
    ),
    "keepAliveIntervalDesc": MessageLookupByLibrary.simpleMessage(
      "TCP keep-alive interval",
    ),
    "kernel": MessageLookupByLibrary.simpleMessage("Kernel"),
    "key": MessageLookupByLibrary.simpleMessage("Key"),
    "ko": MessageLookupByLibrary.simpleMessage("Korean"),
    "label": MessageLookupByLibrary.simpleMessage("Label"),
    "language": MessageLookupByLibrary.simpleMessage("Language"),
    "large": MessageLookupByLibrary.simpleMessage("Large"),
    "launchInterrupted": MessageLookupByLibrary.simpleMessage(
      "Launch did not finish",
    ),
    "launchInterruptedTip": MessageLookupByLibrary.simpleMessage(
      "The app exited unexpectedly while it was starting up last time. Automatic setup was skipped for this launch; you can start it manually to retry.",
    ),
    "light": MessageLookupByLibrary.simpleMessage("Light"),
    "lineIssueTip": m45,
    "lineWrap": MessageLookupByLibrary.simpleMessage("Word wrap"),
    "link": MessageLookupByLibrary.simpleMessage("Link"),
    "linkDesc": MessageLookupByLibrary.simpleMessage(
      "Obtain a profile from a subscription link or a proxy share link",
    ),
    "liquidGlass": MessageLookupByLibrary.simpleMessage("Liquid Glass"),
    "listDisplay": MessageLookupByLibrary.simpleMessage("List display"),
    "listen": MessageLookupByLibrary.simpleMessage("Listen"),
    "listenRoutingMark": MessageLookupByLibrary.simpleMessage(
      "Listen routing mark",
    ),
    "listenRoutingMarkDesc": MessageLookupByLibrary.simpleMessage(
      "Listen routing mark works only on Linux.",
    ),
    "liveConnections": MessageLookupByLibrary.simpleMessage("Live connections"),
    "loading": MessageLookupByLibrary.simpleMessage("Loading…"),
    "local": MessageLookupByLibrary.simpleMessage("Local"),
    "localNetworkDeniedTip": MessageLookupByLibrary.simpleMessage(
      "Local network permission denied: using the gvisor stack, LAN is unreachable.",
    ),
    "locationPermission": MessageLookupByLibrary.simpleMessage(
      "Location permission",
    ),
    "locationPermissionDeniedMessage": MessageLookupByLibrary.simpleMessage(
      "Location permission was denied, so the current Wi-Fi name cannot be read. Please enable location permission manually in system settings.",
    ),
    "locationPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "The system requires location permission to read the Wi-Fi name. On Android choose \"Allow all the time\", otherwise the Wi-Fi name cannot be read while the app is in the background.",
    ),
    "locationPermissionGuide": m46,
    "locationPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "Location permission required",
    ),
    "log": MessageLookupByLibrary.simpleMessage("Log"),
    "logLevel": MessageLookupByLibrary.simpleMessage("Log level"),
    "logcat": MessageLookupByLibrary.simpleMessage("Logcat"),
    "logcatDesc": MessageLookupByLibrary.simpleMessage(
      "Turning off Logcat hides the logs entry.",
    ),
    "logs": MessageLookupByLibrary.simpleMessage("Logs"),
    "logsAndDiagnostics": MessageLookupByLibrary.simpleMessage(
      "Logs and diagnostics",
    ),
    "logsRetentionNote": m47,
    "loopback": MessageLookupByLibrary.simpleMessage("UWP loopback exemption"),
    "loose": MessageLookupByLibrary.simpleMessage("Loose"),
    "mainScreen": MessageLookupByLibrary.simpleMessage("Main"),
    "matchCase": MessageLookupByLibrary.simpleMessage("Match case"),
    "matchSourceIp": MessageLookupByLibrary.simpleMessage("Match source IP"),
    "matchTarget": MessageLookupByLibrary.simpleMessage("MATCH-TARGET"),
    "maxFailedTimes": MessageLookupByLibrary.simpleMessage("Max failures"),
    "maxLengthTip": m48,
    "maximize": MessageLookupByLibrary.simpleMessage("Maximize"),
    "memoryInfo": MessageLookupByLibrary.simpleMessage("Memory info"),
    "mihomoOnly": MessageLookupByLibrary.simpleMessage("mihomo only"),
    "mihomoOnlyNote": MessageLookupByLibrary.simpleMessage(
      "Applies only while the core is mihomo.",
    ),
    "minimize": MessageLookupByLibrary.simpleMessage("Minimize"),
    "minimizeOnExit": MessageLookupByLibrary.simpleMessage("Minimize on exit"),
    "minutes": MessageLookupByLibrary.simpleMessage("minutes"),
    "minutesAgo": m49,
    "minutesAgoShort": m50,
    "mode": MessageLookupByLibrary.simpleMessage("Mode"),
    "monthsAgo": m51,
    "monthsAgoShort": m52,
    "more": MessageLookupByLibrary.simpleMessage("More"),
    "name": MessageLookupByLibrary.simpleMessage("Name"),
    "nameResolution": MessageLookupByLibrary.simpleMessage("Resolution"),
    "network": MessageLookupByLibrary.simpleMessage("Network"),
    "networkAccessDeniedError": m53,
    "networkBadResponseError": m54,
    "networkCancelledError": MessageLookupByLibrary.simpleMessage(
      "The request was cancelled",
    ),
    "networkConnectionError": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t connect to the server. Check your network connection or proxy settings",
    ),
    "networkHostLookupError": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t resolve the server address. Check that the URL is correct and DNS is working",
    ),
    "networkNotFoundError": m55,
    "networkRateLimitedError": MessageLookupByLibrary.simpleMessage(
      "Too many requests (HTTP 429). Wait a moment and try again",
    ),
    "networkRequestFailed": m56,
    "networkServerError": m57,
    "networkSpeed": MessageLookupByLibrary.simpleMessage("Network speed"),
    "networkTakeover": MessageLookupByLibrary.simpleMessage("Traffic takeover"),
    "networkTimeoutError": MessageLookupByLibrary.simpleMessage(
      "The request timed out. Check your network or proxy, then try again",
    ),
    "networkTlsError": MessageLookupByLibrary.simpleMessage(
      "Secure connection failed. The server\'s certificate may be invalid, or the connection is being intercepted. Please check that the link is correct and the system time is accurate, then try again.",
    ),
    "nextMatch": MessageLookupByLibrary.simpleMessage("Next match"),
    "noData": MessageLookupByLibrary.simpleMessage("No data"),
    "noLongerRemind": MessageLookupByLibrary.simpleMessage(
      "Don\'t remind me again",
    ),
    "noNetworkApp": MessageLookupByLibrary.simpleMessage("No-network apps"),
    "noProfileSelected": MessageLookupByLibrary.simpleMessage(
      "No profile selected",
    ),
    "noResolve": MessageLookupByLibrary.simpleMessage("Don\'t resolve IP"),
    "noResolveHostname": MessageLookupByLibrary.simpleMessage(
      "Don\'t resolve hostname",
    ),
    "noSearchResults": MessageLookupByLibrary.simpleMessage(
      "No matching results",
    ),
    "nodes": MessageLookupByLibrary.simpleMessage("Nodes"),
    "none": MessageLookupByLibrary.simpleMessage("None"),
    "notRunning": MessageLookupByLibrary.simpleMessage("Not running"),
    "notSelectedTip": MessageLookupByLibrary.simpleMessage(
      "The current proxy group cannot be selected",
    ),
    "nullProfileDesc": MessageLookupByLibrary.simpleMessage(
      "Add a profile to get started",
    ),
    "nullTip": m58,
    "numberRangeTip": m59,
    "numberTip": m60,
    "obfs": MessageLookupByLibrary.simpleMessage("Obfuscation"),
    "obfsHost": MessageLookupByLibrary.simpleMessage("Obfuscation host"),
    "obfsMode": MessageLookupByLibrary.simpleMessage("Obfuscation mode"),
    "obfsParam": MessageLookupByLibrary.simpleMessage("Obfuscation parameter"),
    "obfsPassword": MessageLookupByLibrary.simpleMessage(
      "Obfuscation password",
    ),
    "onDemand": MessageLookupByLibrary.simpleMessage("On demand"),
    "onlyStatisticsProxy": MessageLookupByLibrary.simpleMessage(
      "Only count proxy traffic",
    ),
    "optional": MessageLookupByLibrary.simpleMessage("Optional"),
    "options": MessageLookupByLibrary.simpleMessage("Options"),
    "other": MessageLookupByLibrary.simpleMessage("Other"),
    "outbound": MessageLookupByLibrary.simpleMessage("Outbound"),
    "outboundIp": MessageLookupByLibrary.simpleMessage("Outbound IP"),
    "outboundProbeFailed": MessageLookupByLibrary.simpleMessage(
      "Outbound probe failed",
    ),
    "outboundProbeFailedNextStep": MessageLookupByLibrary.simpleMessage(
      "The core is still running; the probe target may be unreachable. Retry the probe, or switch nodes and try again.",
    ),
    "overrideEntries": MessageLookupByLibrary.simpleMessage("Override entries"),
    "parsePureIp": MessageLookupByLibrary.simpleMessage("Parse pure IP"),
    "password": MessageLookupByLibrary.simpleMessage("Password"),
    "paste": MessageLookupByLibrary.simpleMessage("Paste"),
    "pickFromAlbum": MessageLookupByLibrary.simpleMessage("Choose from album"),
    "pinWindow": MessageLookupByLibrary.simpleMessage("Pin window"),
    "pleaseUploadValidQrcode": MessageLookupByLibrary.simpleMessage(
      "Please upload a valid QR code",
    ),
    "plugin": MessageLookupByLibrary.simpleMessage("Plugin"),
    "pluginHost": MessageLookupByLibrary.simpleMessage("Plugin host"),
    "pluginMode": MessageLookupByLibrary.simpleMessage("Plugin mode"),
    "ports": MessageLookupByLibrary.simpleMessage("Ports"),
    "preSharedKey": MessageLookupByLibrary.simpleMessage("Pre-shared key"),
    "prerequisites": MessageLookupByLibrary.simpleMessage("Prerequisites"),
    "previousMatch": MessageLookupByLibrary.simpleMessage("Previous match"),
    "privateKey": MessageLookupByLibrary.simpleMessage("Private key"),
    "privateKeyPassphrase": MessageLookupByLibrary.simpleMessage(
      "Private key passphrase",
    ),
    "process": MessageLookupByLibrary.simpleMessage("Process"),
    "profile": MessageLookupByLibrary.simpleMessage("Profile"),
    "profileAutoUpdateIntervalInvalidValidationDesc":
        MessageLookupByLibrary.simpleMessage(
          "Please enter a valid interval. Please enter a number of minutes greater than 0, for example 60.",
        ),
    "profileAutoUpdateIntervalNullValidationDesc":
        MessageLookupByLibrary.simpleMessage(
          "Please enter the auto-update interval",
        ),
    "profileCoreAndroidNote": MessageLookupByLibrary.simpleMessage(
      "On Android, the sing-box VPN runtime takes over.",
    ),
    "profileCoreWindowsNote": MessageLookupByLibrary.simpleMessage(
      "On Windows, sing-box runs as a subprocess, so place its binary first.",
    ),
    "profileDeleted": m61,
    "profileHasUpdate": MessageLookupByLibrary.simpleMessage(
      "The profile has been modified. Turn off auto update?",
    ),
    "profileImportedNextStepCurrent": MessageLookupByLibrary.simpleMessage(
      "It is now the current profile. Tap the ring on the home screen to connect.",
    ),
    "profileImportedNextStepOther": MessageLookupByLibrary.simpleMessage(
      "Select it on the profiles page to use it.",
    ),
    "profileImportedSummary": m62,
    "profileImportedSummaryUnknown": m63,
    "profileNameNullValidationDesc": MessageLookupByLibrary.simpleMessage(
      "Please enter the profile name",
    ),
    "profileUrlInvalidValidationDesc": MessageLookupByLibrary.simpleMessage(
      "Please enter a valid profile URL. For example https://example.com/subscription. Please check the link is complete and try again.",
    ),
    "profileUrlNullValidationDesc": MessageLookupByLibrary.simpleMessage(
      "Please enter the profile URL",
    ),
    "profiles": MessageLookupByLibrary.simpleMessage("Profiles"),
    "profilesImportedCount": m64,
    "profilesSort": MessageLookupByLibrary.simpleMessage("Sort profiles"),
    "project": MessageLookupByLibrary.simpleMessage("Project"),
    "protocol": MessageLookupByLibrary.simpleMessage("Protocol"),
    "protocolParam": MessageLookupByLibrary.simpleMessage("Protocol parameter"),
    "proxies": MessageLookupByLibrary.simpleMessage("Proxies"),
    "proxiesProfileLabel": m65,
    "proxyGroup": MessageLookupByLibrary.simpleMessage("Proxy group"),
    "proxyProviders": MessageLookupByLibrary.simpleMessage("Proxy providers"),
    "proxySettings": MessageLookupByLibrary.simpleMessage(
      "Proxy and speed test",
    ),
    "proxyType": MessageLookupByLibrary.simpleMessage("Proxy type"),
    "pruneCache": MessageLookupByLibrary.simpleMessage("Prune cache"),
    "pruneCacheDone": m66,
    "pruneCacheTip": MessageLookupByLibrary.simpleMessage(
      "Prune orphaned cache files that no profile or provider references? Referenced files are kept.",
    ),
    "publicKey": MessageLookupByLibrary.simpleMessage("Public key"),
    "pureBlack": MessageLookupByLibrary.simpleMessage("Pure black"),
    "pureBlackMode": MessageLookupByLibrary.simpleMessage("Pure black mode"),
    "qrcode": MessageLookupByLibrary.simpleMessage("QR code"),
    "qrcodeDesc": MessageLookupByLibrary.simpleMessage(
      "Scan a QR code to obtain a profile",
    ),
    "quickActions": MessageLookupByLibrary.simpleMessage("Quick actions"),
    "quickEdit": MessageLookupByLibrary.simpleMessage("Quick edit"),
    "recentRequests": MessageLookupByLibrary.simpleMessage("Recent requests"),
    "redo": MessageLookupByLibrary.simpleMessage("Redo"),
    "regex": MessageLookupByLibrary.simpleMessage("Regex"),
    "remote": MessageLookupByLibrary.simpleMessage("Remote"),
    "remoteDestination": MessageLookupByLibrary.simpleMessage(
      "Remote destination",
    ),
    "remoteDnsResolve": MessageLookupByLibrary.simpleMessage(
      "Remote DNS resolution",
    ),
    "remove": MessageLookupByLibrary.simpleMessage("Remove"),
    "rename": MessageLookupByLibrary.simpleMessage("Rename"),
    "replace": MessageLookupByLibrary.simpleMessage("Replace"),
    "replaceAll": MessageLookupByLibrary.simpleMessage("Replace all"),
    "request": MessageLookupByLibrary.simpleMessage("Request"),
    "requests": MessageLookupByLibrary.simpleMessage("Requests"),
    "requestsAndUpdates": MessageLookupByLibrary.simpleMessage(
      "Requests and updates",
    ),
    "required": MessageLookupByLibrary.simpleMessage("Required"),
    "reset": MessageLookupByLibrary.simpleMessage("Reset"),
    "resetPageChangesTip": MessageLookupByLibrary.simpleMessage(
      "This page has changes. Are you sure you want to reset?",
    ),
    "resetSettings": MessageLookupByLibrary.simpleMessage(
      "Restore default settings",
    ),
    "resetSettingsDataDesc": MessageLookupByLibrary.simpleMessage(
      "Subscriptions, profiles, and account data will not be affected.",
    ),
    "resetSettingsDesc": MessageLookupByLibrary.simpleMessage(
      "All settings will be restored to their defaults (the tuned factory defaults).",
    ),
    "resetSettingsDone": MessageLookupByLibrary.simpleMessage(
      "Default settings restored",
    ),
    "resetSettingsReconnectDesc": MessageLookupByLibrary.simpleMessage(
      "The current connection will be disconnected and reconnected with the default settings.",
    ),
    "resourceUpdateInterval": MessageLookupByLibrary.simpleMessage(
      "Auto-update interval",
    ),
    "resourceUpdateIntervalTip": MessageLookupByLibrary.simpleMessage(
      "The auto-update interval must be greater than 0",
    ),
    "resources": MessageLookupByLibrary.simpleMessage("Resources"),
    "respectRules": MessageLookupByLibrary.simpleMessage("Respect rules"),
    "respectRulesDesc": MessageLookupByLibrary.simpleMessage(
      "Respect rules routes DNS connections by the rules and needs a Proxy Server Nameserver.",
    ),
    "restart": MessageLookupByLibrary.simpleMessage("Restart"),
    "restartCoreTip": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to restart the core?",
    ),
    "restore": MessageLookupByLibrary.simpleMessage("Restore"),
    "restoreAllData": MessageLookupByLibrary.simpleMessage("Restore all data"),
    "restoreConvertedProfiles": m67,
    "restoreDefaults": MessageLookupByLibrary.simpleMessage("Restore defaults"),
    "restoreOnlyConfig": MessageLookupByLibrary.simpleMessage(
      "Restore profiles only",
    ),
    "restoreOverwriteAllTip": MessageLookupByLibrary.simpleMessage(
      "Restoring overwrites all current data — profiles and settings — with the backup. Overwritten data cannot be recovered. A snapshot of the current data is saved first so you can roll back. Continue?",
    ),
    "restoreOverwriteProfilesTip": MessageLookupByLibrary.simpleMessage(
      "Restoring overwrites the current profiles with the ones in the backup. Overwritten profiles cannot be recovered. A snapshot of the current data is saved first so you can roll back. Continue?",
    ),
    "restoreSnapshotSaved": m68,
    "restoreSuccess": MessageLookupByLibrary.simpleMessage(
      "Restore successful",
    ),
    "restoreUnconvertedProfiles": m69,
    "result": MessageLookupByLibrary.simpleMessage("Result"),
    "retry": MessageLookupByLibrary.simpleMessage("Retry"),
    "retryProbe": MessageLookupByLibrary.simpleMessage("Retry probe"),
    "routeAddress": MessageLookupByLibrary.simpleMessage("Route addresses"),
    "routeExcludeAddress": MessageLookupByLibrary.simpleMessage(
      "Route exclude addresses",
    ),
    "routingTemplateDefault": MessageLookupByLibrary.simpleMessage(
      "Vessel default",
    ),
    "routingTemplateKeepOriginal": MessageLookupByLibrary.simpleMessage(
      "Keep original configuration",
    ),
    "ru": MessageLookupByLibrary.simpleMessage("Russian"),
    "rule": MessageLookupByLibrary.simpleMessage("Rule"),
    "ruleActionAndDesc": MessageLookupByLibrary.simpleMessage(
      "Logical rule AND",
    ),
    "ruleActionDomainDesc": MessageLookupByLibrary.simpleMessage(
      "Match the full domain",
    ),
    "ruleActionDomainKeywordDesc": MessageLookupByLibrary.simpleMessage(
      "Match a domain keyword",
    ),
    "ruleActionDomainRegexDesc": MessageLookupByLibrary.simpleMessage(
      "Match a domain regex",
    ),
    "ruleActionDomainSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "Match a domain suffix",
    ),
    "ruleActionDomainWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "Wildcard match; only * and ? are supported",
    ),
    "ruleActionDscpDesc": MessageLookupByLibrary.simpleMessage(
      "Match the DSCP mark (tproxy UDP inbound only)",
    ),
    "ruleActionDstPortDesc": MessageLookupByLibrary.simpleMessage(
      "Match the destination port range",
    ),
    "ruleActionGeoipDesc": MessageLookupByLibrary.simpleMessage(
      "Match the IP\'s country code",
    ),
    "ruleActionGeositeDesc": MessageLookupByLibrary.simpleMessage(
      "Match domains in Geosite",
    ),
    "ruleActionInNameDesc": MessageLookupByLibrary.simpleMessage(
      "Match the inbound name",
    ),
    "ruleActionInPortDesc": MessageLookupByLibrary.simpleMessage(
      "Match the inbound port",
    ),
    "ruleActionInTypeDesc": MessageLookupByLibrary.simpleMessage(
      "Match the inbound type",
    ),
    "ruleActionInUserDesc": MessageLookupByLibrary.simpleMessage(
      "Match the inbound username; separate multiple usernames with /",
    ),
    "ruleActionIpAsnDesc": MessageLookupByLibrary.simpleMessage(
      "Match the IP\'s ASN",
    ),
    "ruleActionIpCidr6Desc": MessageLookupByLibrary.simpleMessage(
      "Match an IP address range; IP-CIDR6 is just an alias",
    ),
    "ruleActionIpCidrDesc": MessageLookupByLibrary.simpleMessage(
      "Match an IP address range",
    ),
    "ruleActionIpSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "Match an IP suffix range",
    ),
    "ruleActionMatchDesc": MessageLookupByLibrary.simpleMessage(
      "Match all requests, no conditions needed",
    ),
    "ruleActionNetworkDesc": MessageLookupByLibrary.simpleMessage(
      "Match TCP or UDP",
    ),
    "ruleActionNotDesc": MessageLookupByLibrary.simpleMessage(
      "Logical rule NOT",
    ),
    "ruleActionOrDesc": MessageLookupByLibrary.simpleMessage("Logical rule OR"),
    "ruleActionProcessNameDesc": MessageLookupByLibrary.simpleMessage(
      "Match by process name; matches the package name on Android",
    ),
    "ruleActionProcessNameRegexDesc": MessageLookupByLibrary.simpleMessage(
      "Match by process name regex; matches the package name on Android",
    ),
    "ruleActionProcessNameWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "Match by process name wildcard; only * and ? are supported",
    ),
    "ruleActionProcessPathDesc": MessageLookupByLibrary.simpleMessage(
      "Match by the full process path",
    ),
    "ruleActionProcessPathRegexDesc": MessageLookupByLibrary.simpleMessage(
      "Match by process path regex",
    ),
    "ruleActionProcessPathWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "Match by process path wildcard; only * and ? are supported",
    ),
    "ruleActionRematchNameDesc": MessageLookupByLibrary.simpleMessage(
      "Match the rematch name; separate multiple names with /",
    ),
    "ruleActionRuleSetDesc": MessageLookupByLibrary.simpleMessage(
      "Reference a rule set; requires rule-providers",
    ),
    "ruleActionSrcGeoipDesc": MessageLookupByLibrary.simpleMessage(
      "Match the source IP\'s country code",
    ),
    "ruleActionSrcIpAsnDesc": MessageLookupByLibrary.simpleMessage(
      "Match the source IP\'s ASN",
    ),
    "ruleActionSrcIpCidrDesc": MessageLookupByLibrary.simpleMessage(
      "Match a source IP address range",
    ),
    "ruleActionSrcIpSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "Match a source IP suffix range",
    ),
    "ruleActionSrcPortDesc": MessageLookupByLibrary.simpleMessage(
      "Match the source port range",
    ),
    "ruleActionSubRuleDesc": MessageLookupByLibrary.simpleMessage(
      "Match into a sub-rule; mind the parentheses",
    ),
    "ruleActionUidDesc": MessageLookupByLibrary.simpleMessage(
      "Match the Linux user ID",
    ),
    "rulePresetBittorrentDirect": MessageLookupByLibrary.simpleMessage(
      "BitTorrent direct",
    ),
    "rulePresetBlockDot": MessageLookupByLibrary.simpleMessage(
      "Block DNS over TLS",
    ),
    "rulePresetBlockLoopback": MessageLookupByLibrary.simpleMessage(
      "Block proxy loopback",
    ),
    "rulePresetBlockQuic": MessageLookupByLibrary.simpleMessage("Block QUIC"),
    "rulePresetBlockStun": MessageLookupByLibrary.simpleMessage("Block STUN"),
    "rulePresetLanDirect": MessageLookupByLibrary.simpleMessage("LAN direct"),
    "rulePresetSystemServicesDirect": MessageLookupByLibrary.simpleMessage(
      "Apple and Microsoft direct",
    ),
    "ruleProviders": MessageLookupByLibrary.simpleMessage("Rule providers"),
    "ruleSetEmptyTip": MessageLookupByLibrary.simpleMessage(
      "The rule set has no usable entries",
    ),
    "ruleSetInvalidTip": MessageLookupByLibrary.simpleMessage(
      "This mrs file cannot be read. Please make sure the file is complete and in mrs format, then try again.",
    ),
    "ruleSetMixedTip": MessageLookupByLibrary.simpleMessage(
      "The rule set mixes domains and IP ranges, so its type cannot be told",
    ),
    "ruleTarget": MessageLookupByLibrary.simpleMessage("Rule target"),
    "rules": MessageLookupByLibrary.simpleMessage("Rules"),
    "runTime": MessageLookupByLibrary.simpleMessage("Run time"),
    "running": MessageLookupByLibrary.simpleMessage("Running"),
    "runningCore": MessageLookupByLibrary.simpleMessage("Running core"),
    "runtimeConfig": MessageLookupByLibrary.simpleMessage("Runtime config"),
    "safeMode": MessageLookupByLibrary.simpleMessage("Safe mode"),
    "safeModeAppTitle": m70,
    "saturation": MessageLookupByLibrary.simpleMessage("Saturation"),
    "save": MessageLookupByLibrary.simpleMessage("Save"),
    "saveChanges": MessageLookupByLibrary.simpleMessage("Save the changes?"),
    "search": MessageLookupByLibrary.simpleMessage("Search"),
    "seconds": MessageLookupByLibrary.simpleMessage("seconds"),
    "secondsCount": m71,
    "selectAll": MessageLookupByLibrary.simpleMessage("Select all"),
    "selected": MessageLookupByLibrary.simpleMessage("Selected"),
    "server": MessageLookupByLibrary.simpleMessage("Server"),
    "serviceCheck": MessageLookupByLibrary.simpleMessage("Check"),
    "serviceFailed": MessageLookupByLibrary.simpleMessage("Check failed"),
    "serviceStatus": MessageLookupByLibrary.simpleMessage("Service status"),
    "settings": MessageLookupByLibrary.simpleMessage("Settings"),
    "shareLinkUnreadable": m72,
    "shareLinksInvalid": MessageLookupByLibrary.simpleMessage(
      "No proxy could be read from the links. Please make sure the links are complete and not expired, then try again.",
    ),
    "show": MessageLookupByLibrary.simpleMessage("Show"),
    "showLess": MessageLookupByLibrary.simpleMessage("Collapse"),
    "showMore": MessageLookupByLibrary.simpleMessage("Expand"),
    "showNotificationStopAction": MessageLookupByLibrary.simpleMessage(
      "Stop button in notification",
    ),
    "showPassword": MessageLookupByLibrary.simpleMessage("Show password"),
    "silentLaunch": MessageLookupByLibrary.simpleMessage("Silent launch"),
    "silentLaunchDesc": MessageLookupByLibrary.simpleMessage(
      "Silent launch starts without showing the window.",
    ),
    "singBoxBinaryMissing": MessageLookupByLibrary.simpleMessage(
      "sing-box binary not found",
    ),
    "singBoxDegradationKindChain": MessageLookupByLibrary.simpleMessage(
      "Chains",
    ),
    "singBoxDegradationKindGroupDropped": MessageLookupByLibrary.simpleMessage(
      "Dropped groups",
    ),
    "singBoxDegradationKindGroupMember": MessageLookupByLibrary.simpleMessage(
      "Group members",
    ),
    "singBoxDegradationKindGroupNested": MessageLookupByLibrary.simpleMessage(
      "Nested groups",
    ),
    "singBoxDegradationKindGroupType": MessageLookupByLibrary.simpleMessage(
      "Group types",
    ),
    "singBoxDegradationKindNodeProtocol": MessageLookupByLibrary.simpleMessage(
      "Node protocols",
    ),
    "singBoxDegradationKindOther": MessageLookupByLibrary.simpleMessage(
      "Other",
    ),
    "singBoxDegradationKindRouting": MessageLookupByLibrary.simpleMessage(
      "Routing",
    ),
    "singBoxDegradationReasonChain": MessageLookupByLibrary.simpleMessage(
      "The chain target is unavailable under sing-box, so the chain does not apply. To make this take effect, please switch to the mihomo core.",
    ),
    "singBoxDegradationReasonChainGroup": MessageLookupByLibrary.simpleMessage(
      "Group-level dialer-proxy has no sing-box equivalent. To make this take effect, please switch to the mihomo core.",
    ),
    "singBoxDegradationReasonGroupCycle": MessageLookupByLibrary.simpleMessage(
      "Its members form a reference cycle; the whole group is not carried over. Please fix the member references and import again, or switch to the mihomo core.",
    ),
    "singBoxDegradationReasonGroupDropped": MessageLookupByLibrary.simpleMessage(
      "Every member is unavailable, so the group was dropped. Please check that the member nodes work and import again, or switch to the mihomo core.",
    ),
    "singBoxDegradationReasonGroupMember": m73,
    "singBoxDegradationReasonGroupMemberReject":
        MessageLookupByLibrary.simpleMessage(
          "REJECT has no sing-box outbound and was pruned. To make this take effect, please switch to the mihomo core.",
        ),
    "singBoxDegradationReasonGroupNested": MessageLookupByLibrary.simpleMessage(
      "Its members include other groups; nested groups are not carried over. Please expand nested groups into nodes and import again, or switch to the mihomo core.",
    ),
    "singBoxDegradationReasonGroupType": m74,
    "singBoxDegradationReasonNodeProtocol": m75,
    "singBoxDegradationReasonNodeUnusable": MessageLookupByLibrary.simpleMessage(
      "Missing a field sing-box requires (the WireGuard local address). Please add the WireGuard local address and import again.",
    ),
    "singBoxDegradationReasonRouting": m76,
    "singBoxDegradationRoutingItemName": MessageLookupByLibrary.simpleMessage(
      "Subscription routing rules",
    ),
    "singBoxDegradationSourceChain": MessageLookupByLibrary.simpleMessage(
      "The chained dialer target is unusable in sing-box; no detour was written",
    ),
    "singBoxDegradationSourceChainGroup": MessageLookupByLibrary.simpleMessage(
      "Group-level dialer-proxy has no sing-box field",
    ),
    "singBoxDegradationSourceGroupCycle": MessageLookupByLibrary.simpleMessage(
      "Group members form a reference cycle; the whole group is not carried over",
    ),
    "singBoxDegradationSourceGroupDropped":
        MessageLookupByLibrary.simpleMessage("All group members are unusable"),
    "singBoxDegradationSourceGroupNested": MessageLookupByLibrary.simpleMessage(
      "Group members nest deeper than one level; the whole group is not carried over",
    ),
    "singBoxDegradationSourceGroupType": m77,
    "singBoxDegradationSourceMember": m78,
    "singBoxDegradationSourceProtocol": m79,
    "singBoxDegradationSourceReject": MessageLookupByLibrary.simpleMessage(
      "REJECT members have no outbound in sing-box 1.13+ and were dropped",
    ),
    "singBoxDegradationSourceRouting": m80,
    "singBoxDegradationSourceWireguard": MessageLookupByLibrary.simpleMessage(
      "WireGuard node is missing its local address (ip/ipv6)",
    ),
    "singBoxDegradationsAllCarried": MessageLookupByLibrary.simpleMessage(
      "Everything is carried over to sing-box",
    ),
    "singBoxDegradationsCount": m81,
    "singBoxDegradationsImportSummary": m82,
    "singBoxDegradationsImportTitle": MessageLookupByLibrary.simpleMessage(
      "Imported, with sing-box degradations",
    ),
    "singBoxDegradationsNative": MessageLookupByLibrary.simpleMessage(
      "Native sing-box config, used as-is: nothing is translated, so no degradation list applies",
    ),
    "singBoxDegradationsTitle": MessageLookupByLibrary.simpleMessage(
      "Sing-box degradations",
    ),
    "singBoxDegradationsView": MessageLookupByLibrary.simpleMessage(
      "View list",
    ),
    "singBoxDetailEmptyOrUnknownClash": MessageLookupByLibrary.simpleMessage(
      "The config is empty or not a recognizable Clash config",
    ),
    "singBoxDetailMihomoStopFailed": MessageLookupByLibrary.simpleMessage(
      "mihomo could not be stopped, so sing-box was not started, to avoid both cores running at once.",
    ),
    "singBoxDetailMihomoStopUnreleased": MessageLookupByLibrary.simpleMessage(
      "mihomo answered the stop, but its running state or ports are not released yet, so sing-box was not started.",
    ),
    "singBoxDetailNativeForMihomo": MessageLookupByLibrary.simpleMessage(
      "This config is a native sing-box config that mihomo cannot use; switch to the sing-box core",
    ),
    "singBoxDetailNativeNoClashApi": MessageLookupByLibrary.simpleMessage(
      "The native config does not declare clash_api (experimental.clash_api), so Vessel cannot take over its panel",
    ),
    "singBoxDetailNoUsableOutbound": MessageLookupByLibrary.simpleMessage(
      "No outbound is usable by sing-box; the config only has direct/block outbounds",
    ),
    "singBoxDetailNoUsableOutboundSummary":
        MessageLookupByLibrary.simpleMessage("No usable outbound"),
    "singBoxDetailPanelUnresponsive": MessageLookupByLibrary.simpleMessage(
      "sing-box started, but its panel API did not respond",
    ),
    "singBoxDetailStartAlreadyRunning": MessageLookupByLibrary.simpleMessage(
      "sing-box is already running.",
    ),
    "singBoxDetailStartChannelTimeout": m83,
    "singBoxDetailStartExitedEarly": m84,
    "singBoxDetailStartSlow": m85,
    "singBoxDetailSwitchPortNotReleased": m86,
    "singBoxDownload": MessageLookupByLibrary.simpleMessage(
      "Download sing-box",
    ),
    "singBoxDownloadChecksumMismatch": MessageLookupByLibrary.simpleMessage(
      "The downloaded sing-box archive failed its checksum and was deleted. Please retry.",
    ),
    "singBoxDownloadFailedAllRoutes": m87,
    "singBoxDownloadFailedGeneric": MessageLookupByLibrary.simpleMessage(
      "Downloading sing-box failed. Check the network and retry.",
    ),
    "singBoxDownloadFailedHttp": m88,
    "singBoxDownloadHint": MessageLookupByLibrary.simpleMessage(
      "Vessel does not bundle sing-box. Download the pinned official build (about 33 MB) into the app data folder — it survives app updates. Placing sing-box.exe manually also works, see tools/singbox/README.md.",
    ),
    "singBoxDownloadNoBinaryInArchive": MessageLookupByLibrary.simpleMessage(
      "The downloaded sing-box archive contains no usable sing-box.exe. Please download again. If it still fails, place sing-box.exe manually as the download notes describe.",
    ),
    "singBoxDownloadRetry": MessageLookupByLibrary.simpleMessage(
      "Retry download",
    ),
    "singBoxDownloadRouteAppProxy": MessageLookupByLibrary.simpleMessage(
      "Core proxy",
    ),
    "singBoxDownloadRouteDirect": MessageLookupByLibrary.simpleMessage(
      "Direct",
    ),
    "singBoxDownloadRouteSystemProxy": MessageLookupByLibrary.simpleMessage(
      "System proxy",
    ),
    "singBoxDownloadTimeout": MessageLookupByLibrary.simpleMessage(
      "Downloading sing-box timed out. Check the network and retry.",
    ),
    "singBoxDownloadUnsupportedArch": m89,
    "singBoxDownloading": m90,
    "singBoxDropGroupTypes": m91,
    "singBoxDropGroupsDead": m92,
    "singBoxDropNodesUnusable": m93,
    "singBoxDropOthers": m94,
    "singBoxDropProtocols": m95,
    "singBoxDropRejectMembers": m96,
    "singBoxDropRules": m97,
    "singBoxManagedBinary": m98,
    "singBoxMsgUnknown": m99,
    "singBoxNativeInvalidJson": MessageLookupByLibrary.simpleMessage(
      "The config is not valid JSON and cannot be used as a native sing-box config. Please fix the config and import it again, or switch to the mihomo core.",
    ),
    "singBoxNativeMissingOutbounds": MessageLookupByLibrary.simpleMessage(
      "The config has no outbounds and cannot be used as a native sing-box config. Please add outbounds and import again, or switch to the mihomo core.",
    ),
    "singBoxNativeTopNotObject": MessageLookupByLibrary.simpleMessage(
      "The config top level is not a JSON object and cannot be used as a native sing-box config. Please make the top level a JSON object and import again, or switch to the mihomo core.",
    ),
    "singBoxPanelUnavailable": MessageLookupByLibrary.simpleMessage(
      "Panel unavailable under sing-box",
    ),
    "singBoxPortBusyLeftover": m100,
    "singBoxPortBusyNamedProgram": m101,
    "singBoxPortBusyOwnMihomo": m102,
    "singBoxPortBusyUnknown": m103,
    "singBoxPortBusyUnknownProgram": m104,
    "singBoxStatusCrashNextStep": MessageLookupByLibrary.simpleMessage(
      "Please reconnect. If it keeps happening, check the logs or switch to the mihomo core.",
    ),
    "singBoxStatusCrashNoLog": MessageLookupByLibrary.simpleMessage(
      "no log output",
    ),
    "singBoxStatusCrashed": m105,
    "singBoxStatusRunningNativeProxy": m106,
    "singBoxStatusRunningNativeTun": m107,
    "singBoxStatusRunningRenderedProxy": m108,
    "singBoxStatusRunningRenderedTun": m109,
    "singBoxStatusRunningSystemProxy": m110,
    "singBoxStatusRunningTun": MessageLookupByLibrary.simpleMessage(
      "sing-box is running (Android TUN)",
    ),
    "singBoxStatusUntranslatedSuffix": m111,
    "singBoxStopUnconfirmed": MessageLookupByLibrary.simpleMessage(
      "sing-box did not confirm the stop and is still running. Tap disconnect again to retry.",
    ),
    "singleAdd": MessageLookupByLibrary.simpleMessage("Single add"),
    "singleImport": MessageLookupByLibrary.simpleMessage("Single import"),
    "singleValueTip": m112,
    "skipCertVerify": MessageLookupByLibrary.simpleMessage(
      "Skip certificate verification",
    ),
    "skipDomain": MessageLookupByLibrary.simpleMessage("Skip domains"),
    "skipDstAddress": MessageLookupByLibrary.simpleMessage(
      "Skip destination addresses",
    ),
    "skipSrcAddress": MessageLookupByLibrary.simpleMessage(
      "Skip source addresses",
    ),
    "sliders": MessageLookupByLibrary.simpleMessage("Sliders"),
    "sniffer": MessageLookupByLibrary.simpleMessage("Sniffer"),
    "sort": MessageLookupByLibrary.simpleMessage("Sort"),
    "source": MessageLookupByLibrary.simpleMessage("Source"),
    "specialProxy": MessageLookupByLibrary.simpleMessage("Special proxy"),
    "specialRules": MessageLookupByLibrary.simpleMessage("Special rules"),
    "speedStatistics": MessageLookupByLibrary.simpleMessage("Speed statistics"),
    "speedTest": MessageLookupByLibrary.simpleMessage("Speed test"),
    "speedTestReading": m113,
    "speedTestTrafficNotice": MessageLookupByLibrary.simpleMessage(
      "A speed test downloads about 20–100 MB through this node. On a mobile network, mind your data plan.",
    ),
    "speedTestUnavailableUnderSingBox": MessageLookupByLibrary.simpleMessage(
      "Speed test is unavailable under the sing-box core",
    ),
    "speedTestUnmeasurable": MessageLookupByLibrary.simpleMessage(
      "Can\'t measure",
    ),
    "speedTesting": MessageLookupByLibrary.simpleMessage("Testing…"),
    "splitStrategy": MessageLookupByLibrary.simpleMessage("Split strategy"),
    "splitStrategyNotEmpty": MessageLookupByLibrary.simpleMessage(
      "Split strategy cannot be empty",
    ),
    "ssidsEmpty": MessageLookupByLibrary.simpleMessage("SSIDs are empty"),
    "stackMode": MessageLookupByLibrary.simpleMessage("Stack mode"),
    "stackTrace": MessageLookupByLibrary.simpleMessage("Stack trace"),
    "standard": MessageLookupByLibrary.simpleMessage("Standard"),
    "start": MessageLookupByLibrary.simpleMessage("Start"),
    "startVpn": MessageLookupByLibrary.simpleMessage("Starting VPN…"),
    "startupAndBackground": MessageLookupByLibrary.simpleMessage(
      "Startup and background",
    ),
    "status": MessageLookupByLibrary.simpleMessage("Status"),
    "statusDesc": MessageLookupByLibrary.simpleMessage(
      "With DNS off, the system DNS is used.",
    ),
    "stop": MessageLookupByLibrary.simpleMessage("Stop"),
    "stopVpn": MessageLookupByLibrary.simpleMessage("Stopping VPN…"),
    "strategy": MessageLookupByLibrary.simpleMessage("Strategy"),
    "strictRoute": MessageLookupByLibrary.simpleMessage("Strict route"),
    "strictRouteDesc": MessageLookupByLibrary.simpleMessage(
      "Strict route keeps traffic such as DNS from bypassing TUN, and with IPv6 off it blocks this device\'s IPv6 connections.",
    ),
    "style": MessageLookupByLibrary.simpleMessage("Style"),
    "submit": MessageLookupByLibrary.simpleMessage("Submit"),
    "subscriptionInfo": MessageLookupByLibrary.simpleMessage(
      "Subscription info",
    ),
    "subscriptions": MessageLookupByLibrary.simpleMessage("Subscriptions"),
    "sudoPasswordTitle": MessageLookupByLibrary.simpleMessage(
      "Enter your password for sudo",
    ),
    "suspended": MessageLookupByLibrary.simpleMessage("Suspended…"),
    "sync": MessageLookupByLibrary.simpleMessage("Sync"),
    "system": MessageLookupByLibrary.simpleMessage("System"),
    "systemApp": MessageLookupByLibrary.simpleMessage("System apps"),
    "systemProxy": MessageLookupByLibrary.simpleMessage("System proxy"),
    "tapToAuthorize": MessageLookupByLibrary.simpleMessage("Tap to authorize"),
    "target": MessageLookupByLibrary.simpleMessage("Target"),
    "tcpConcurrent": MessageLookupByLibrary.simpleMessage("TCP concurrent"),
    "testUrl": MessageLookupByLibrary.simpleMessage("Test URL"),
    "testUrlApplyNote": MessageLookupByLibrary.simpleMessage(
      "A change here reaches the core the next time the configuration is applied or the app starts.",
    ),
    "textScale": MessageLookupByLibrary.simpleMessage("Text scaling"),
    "textScalePreview": MessageLookupByLibrary.simpleMessage(
      "Text in the app will look like this",
    ),
    "theme": MessageLookupByLibrary.simpleMessage("Theme"),
    "themeMode": MessageLookupByLibrary.simpleMessage("Theme mode"),
    "tight": MessageLookupByLibrary.simpleMessage("Tight"),
    "time": MessageLookupByLibrary.simpleMessage("Time"),
    "timeout": MessageLookupByLibrary.simpleMessage("Timeout"),
    "tip": MessageLookupByLibrary.simpleMessage("Tip"),
    "toggle": MessageLookupByLibrary.simpleMessage("Toggle"),
    "tolerance": MessageLookupByLibrary.simpleMessage("Tolerance"),
    "tools": MessageLookupByLibrary.simpleMessage("Tools"),
    "torch": MessageLookupByLibrary.simpleMessage("Flashlight"),
    "total": MessageLookupByLibrary.simpleMessage("Total"),
    "totalTraffic": MessageLookupByLibrary.simpleMessage("Total traffic"),
    "traffic": MessageLookupByLibrary.simpleMessage("Traffic"),
    "trafficUsage": MessageLookupByLibrary.simpleMessage("Traffic usage"),
    "transport": MessageLookupByLibrary.simpleMessage("Transport"),
    "tun": MessageLookupByLibrary.simpleMessage("TUN"),
    "tunAuthorizationFailed": MessageLookupByLibrary.simpleMessage(
      "TUN could not be authorized, so it was turned off. Please reopen the app as administrator, then turn the TUN on again.",
    ),
    "tunDesc": MessageLookupByLibrary.simpleMessage(
      "TUN works only in administrator mode.",
    ),
    "tunOverrideDesc": MessageLookupByLibrary.simpleMessage(
      "Entries added here replace the TUN settings of every profile; anything not added keeps the profile\'s own setting. Entries a custom profile adds itself take precedence.",
    ),
    "turnOff": MessageLookupByLibrary.simpleMessage("Turn off"),
    "turnOn": MessageLookupByLibrary.simpleMessage("Turn on"),
    "udpRelayMode": MessageLookupByLibrary.simpleMessage("UDP relay mode"),
    "udpTimeout": MessageLookupByLibrary.simpleMessage("UDP timeout"),
    "udpTimeoutDesc": MessageLookupByLibrary.simpleMessage(
      "The UDP timeout is in seconds and works only with the gvisor, system and mixed stacks.",
    ),
    "unavailableUnderSingBox": MessageLookupByLibrary.simpleMessage(
      "Unavailable under sing-box",
    ),
    "undo": MessageLookupByLibrary.simpleMessage("Undo"),
    "unifiedDelay": MessageLookupByLibrary.simpleMessage("Unified delay"),
    "universalImportAndroidNote": MessageLookupByLibrary.simpleMessage(
      "On Android, the sing-box VPN runtime takes over.",
    ),
    "universalImportConfirm": MessageLookupByLibrary.simpleMessage(
      "Confirm import",
    ),
    "universalImportConfirmHint": MessageLookupByLibrary.simpleMessage(
      "After a successful parse, confirm the import here.",
    ),
    "universalImportDefaultLabel": MessageLookupByLibrary.simpleMessage(
      "Vessel import",
    ),
    "universalImportDetected": m114,
    "universalImportDownloadFailed": m115,
    "universalImportDownloadParse": MessageLookupByLibrary.simpleMessage(
      "Download and parse",
    ),
    "universalImportExportCancelled": MessageLookupByLibrary.simpleMessage(
      "Export cancelled.",
    ),
    "universalImportExportFailed": m116,
    "universalImportExportSaved": m117,
    "universalImportExportSingBox": MessageLookupByLibrary.simpleMessage(
      "Export sing-box configuration",
    ),
    "universalImportFailed": m118,
    "universalImportFileReadFailed": m119,
    "universalImportFromFile": MessageLookupByLibrary.simpleMessage(
      "Import from file",
    ),
    "universalImportFromFileDesc": MessageLookupByLibrary.simpleMessage(
      "Clash YAML / sing-box JSON / link text",
    ),
    "universalImportFromPaste": MessageLookupByLibrary.simpleMessage(
      "Parse pasted text",
    ),
    "universalImportFromPasteDesc": MessageLookupByLibrary.simpleMessage(
      "Paste the content, then tap “Parse text”",
    ),
    "universalImportFromUrl": MessageLookupByLibrary.simpleMessage(
      "Import from subscription URL",
    ),
    "universalImportFromUrlDesc": MessageLookupByLibrary.simpleMessage(
      "Supports Clash / sing-box / share links",
    ),
    "universalImportListSeparator": MessageLookupByLibrary.simpleMessage(", "),
    "universalImportNameLabel": MessageLookupByLibrary.simpleMessage(
      "Profile name",
    ),
    "universalImportNativeNote": MessageLookupByLibrary.simpleMessage(
      "; native configurations are saved as-is, without conversion, and routing templates do not apply",
    ),
    "universalImportNoNodes": MessageLookupByLibrary.simpleMessage(
      "No nodes could be parsed. Check the content format.",
    ),
    "universalImportNoNodesToImport": MessageLookupByLibrary.simpleMessage(
      "There are no nodes to import.",
    ),
    "universalImportParseFailed": m120,
    "universalImportParseText": MessageLookupByLibrary.simpleMessage(
      "Parse text",
    ),
    "universalImportPasteHint": MessageLookupByLibrary.simpleMessage(
      "Paste configuration text…",
    ),
    "universalImportPickFile": MessageLookupByLibrary.simpleMessage(
      "Choose a file",
    ),
    "universalImportPreviewTitle": MessageLookupByLibrary.simpleMessage(
      "Parse result",
    ),
    "universalImportSkippedSuffix": m121,
    "universalImportSubtitle": MessageLookupByLibrary.simpleMessage(
      "Clash / sing-box / share links / subscriptions, all in one import",
    ),
    "universalImportTemplateLabel": MessageLookupByLibrary.simpleMessage(
      "Routing template",
    ),
    "universalImportTitle": MessageLookupByLibrary.simpleMessage(
      "Universal import",
    ),
    "universalImportUnsupportedSuffix": m122,
    "universalImportUntranslatedSuffix": m123,
    "universalImportUrlEmpty": MessageLookupByLibrary.simpleMessage(
      "Enter a subscription URL first.",
    ),
    "unknown": MessageLookupByLibrary.simpleMessage("Unknown"),
    "unknownNetworkError": MessageLookupByLibrary.simpleMessage(
      "Unknown network error. Please check the network connection and try again. If it still fails, check the logs.",
    ),
    "unmaximize": MessageLookupByLibrary.simpleMessage("Restore down"),
    "unnamed": MessageLookupByLibrary.simpleMessage("Unnamed"),
    "unpinWindow": MessageLookupByLibrary.simpleMessage("Unpin window"),
    "update": MessageLookupByLibrary.simpleMessage("Update"),
    "upload": MessageLookupByLibrary.simpleMessage("Upload"),
    "url": MessageLookupByLibrary.simpleMessage("URL"),
    "urlTip": m124,
    "useHosts": MessageLookupByLibrary.simpleMessage("Use hosts"),
    "useSystemHosts": MessageLookupByLibrary.simpleMessage("Use system hosts"),
    "usedTraffic": MessageLookupByLibrary.simpleMessage("Used traffic"),
    "username": MessageLookupByLibrary.simpleMessage("Username"),
    "value": MessageLookupByLibrary.simpleMessage("Value"),
    "view": MessageLookupByLibrary.simpleMessage("View"),
    "vpnConfigChangeDetected": MessageLookupByLibrary.simpleMessage(
      "VPN-related configuration change detected",
    ),
    "vpnEnableDesc": MessageLookupByLibrary.simpleMessage(
      "VPN routes all system traffic through VpnService automatically.",
    ),
    "vpnIpv6": MessageLookupByLibrary.simpleMessage("VPN IPv6"),
    "whitelistMode": MessageLookupByLibrary.simpleMessage("Whitelist mode"),
    "writeToSystem": MessageLookupByLibrary.simpleMessage("Write to system"),
    "yearsAgo": m125,
    "yearsAgoShort": m126,
    "zhCN": MessageLookupByLibrary.simpleMessage("Simplified Chinese"),
  };
}
