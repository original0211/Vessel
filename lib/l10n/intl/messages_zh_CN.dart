// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a zh_CN locale. All the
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
  String get localeName => 'zh_CN';

  static String m0(count, skipped) => "将添加 ${count} 项，跳过 ${skipped} 项已存在";

  static String m1(path) => "二进制：${path}";

  static String m2(detail) => "清除数据失败：${detail}";

  static String m3(code) =>
      "Windows 拒绝运行 VesselCore.exe（错误 ${code}）。智能应用控制、AppLocker 等应用控制策略会拦截未签名程序，请在该策略中放行 Vessel 或关闭策略后重试。";

  static String m4(core) => "${core} 未运行";

  static String m5(restored) => "当前配置应用失败，已恢复使用 ${restored}。请稍后重试。";

  static String m6(detail) => "原始信息：${detail}";

  static String m7(core) => "当前配置无法转换为 ${core} 可用的配置，切换已取消。请调整配置后重试。";

  static String m8(core) => "${core} 启动失败。请查看日志后重试。";

  static String m9(core, restored) => "${core} 启动失败，已恢复使用 ${restored}。请稍后重试。";

  static String m10(core) => "正在启动 ${core}…";

  static String m11(name) =>
      "应用连续两次未能完成启动。为打断崩溃循环，已取消选中配置 ${name}，并跳过本次自动配置，你可以随时重新选中它。";

  static String m12(url) => "是否要通过 ${url} 创建配置？";

  static String m13(message) => "内核无法解析该代理：${message}";

  static String m14(proxy, target) =>
      "${proxy} 经 ${target} 拨号，而 ${target} 又会回到 ${proxy}，形成环路";

  static String m15(name) => "名称 ${name} 已被其他代理或策略组使用";

  static String m16(path) => "策略组之间存在循环引用：${path}";

  static String m17(name) => "空组兜底只能是代理，${name} 不存在或是策略组";

  static String m18(name, message) => "${name}不是有效的正则：${message}";

  static String m19(name) => "拨号代理 ${name} 不存在";

  static String m20(names) => "以下代理集不存在：${names}";

  static String m21(names) => "以下代理或策略不存在：${names}";

  static String m22(name) => "${name} 是内置策略名，不能在此使用";

  static String m23(count) => "${count} 天前";

  static String m24(count) => "${count} 天前";

  static String m25(count) => " · 失败${count}";

  static String m26(count) => "近${count}次";

  static String m27(label) => "确定删除选中的${label}吗？";

  static String m28(count) => "删除选中的 ${count} 个排除 SSID？";

  static String m29(label) => "确定删除当前${label}吗？";

  static String m30(label) => "${label}详情";

  static String m31(name) => "经 ${name} 拨号会绕回使用它的代理，连接已中止";

  static String m32(base, route) => "${base}（经${route}）";

  static String m33(label) => "${label}不能为空";

  static String m34(label) => "${label}当前已存在。请换一个名称，或先删除已有的同名项后重试。";

  static String m35(count) => "${count} 项失败";

  static String m36(label, message) => "${label}：${message}";

  static String m37(name) => "${name} 已是最新版本";

  static String m38(name) => "${name} 已更新";

  static String m39(count) => "${count} 小时前";

  static String m40(count) => "${count} 小时前";

  static String m41(target) => "${target} 是一个无效的策略";

  static String m42(ruleSet) => "${ruleSet} 不是有效的规则集";

  static String m43(subRule) => "${subRule} 是一个无效的SUB_RULE";

  static String m44(count) => "${count} 项";

  static String m45(line, message) => "第 ${line} 行：${message}";

  static String m46(appName) =>
      "1. 打开 系统设置 > 隐私与安全性\n2. 选择 定位服务\n3. 在右侧列表中找到并勾选 ${appName}\n\n完成设置后，返回应用即可正常使用。感谢您的配合。";

  static String m47(count) => "默认捕获。内存中保留最近 ${count} 条，应用重启后清空。列表与导出中的凭据均已脱敏。";

  static String m48(label, max) => "${label}最多${max}个字符";

  static String m49(count) => "${count} 分钟前";

  static String m50(count) => "${count} 分钟前";

  static String m51(count) => "${count} 个月前";

  static String m52(count) => "${count} 个月前";

  static String m53(code) => "服务器拒绝访问（HTTP ${code}），链接可能已过期或凭据有误";

  static String m54(code) => "服务器拒绝了请求（HTTP ${code}）。请确认链接与凭据无误后重试。";

  static String m55(code) => "该地址下没有内容（HTTP ${code}），请确认链接是否正确";

  static String m56(detail) => "网络请求失败：${detail}";

  static String m57(code) => "服务器出现问题（HTTP ${code}），请稍后再试";

  static String m58(label) => "暂无${label}";

  static String m59(label, min, max) => "${label}必须在 ${min} 到 ${max} 之间";

  static String m60(label) => "${label}必须为数字";

  static String m61(label) => "已删除「${label}」";

  static String m62(label, nodes, rules) =>
      "已导入「${label}」：${nodes} 个节点、${rules} 条规则。";

  static String m63(label) => "已导入「${label}」（节点与规则数未知）。";

  static String m64(count) => "已导入 ${count} 个配置。";

  static String m65(name, count) => "${name} 等 ${count} 个代理";

  static String m66(count) => "已修剪 ${count} 个缓存文件。";

  static String m67(count) => "${count} 个自定义配置已转换为普通配置（效果已固化进配置文件）";

  static String m68(path) => "恢复前的快照已保存到 ${path}。";

  static String m69(names) => "以下自定义配置转换失败，已原样保留且未启用：${names}";

  static String m70(appName) => "${appName}（安全模式）";

  static String m71(count) => "${count} 秒";

  static String m72(link) => "无法从 ${link} 中读取代理";

  static String m73(member) =>
      "成员 ${member} 在 sing-box 下不可用，已剪除。如需此项生效，请改用 mihomo 核心。";

  static String m74(type) =>
      "组类型 ${type} 未承接，仅保留 select 与 url-test。请把组类型改为 select 或 url-test 后重新导入，或改用 mihomo 核心。";

  static String m75(type) => "协议 ${type} 不受 sing-box 支持。如需此项生效，请改用 mihomo 核心。";

  static String m76(count) =>
      "${count} 条订阅分流规则未移植，由内置模板替代。如需订阅分流规则生效，请改用 mihomo 核心，或在路由模板中调整。";

  static String m77(type) => "组类型 ${type} 未承接（契约只保留 select / url-test）";

  static String m78(member) => "成员 ${member} 在 sing-box 下不可用，已剪除";

  static String m79(type) => "协议 ${type} 不在 sing-box 渲染契约内";

  static String m80(count) => "共 ${count} 条订阅规则未移植，由内置模板替代";

  static String m81(count) => "sing-box 降级 ${count} 项";

  static String m82(count) => "这份配置有 ${count} 项在 sing-box 下被降级，点名清单可逐项查看。";

  static String m83(seconds) =>
      "sing-box 进程仍在运行，但面板通道在 ${seconds} 秒内未响应，已停止本次启动。请重试；若反复出现，请查看日志或改用 mihomo 核心。";

  static String m84(code) => "sing-box 启动后很快退出（退出码 ${code}）。";

  static String m85(seconds) =>
      "sing-box 启动较慢，已超过 ${seconds} 秒仍在等待就绪，请稍候；若长时间无响应，请查看日志。";

  static String m86(port) => "旧核心未释放端口 ${port}，切换已中止。";

  static String m87(routes) => "下载 sing-box 失败：已依次尝试${routes}，均未成功。请检查网络后重试。";

  static String m88(statusCode) =>
      "下载 sing-box 失败：服务器返回 ${statusCode}。请稍后重试；若持续失败，请检查网络后再次下载。";

  static String m89(arch) =>
      "不支持的 Windows 架构：${arch}。请改用与本机架构匹配的版本，或继续使用 mihomo 核心。";

  static String m90(percent) => "正在下载 sing-box…${percent}%";

  static String m91(count) => "分组类型不受支持 ×${count}";

  static String m92(count) => "分组无可用成员 ×${count}";

  static String m93(count) => "节点不可用 ×${count}";

  static String m94(count) => "其他未翻译项 ×${count}";

  static String m95(entries) => "节点协议不受 sing-box 支持：${entries}";

  static String m96(count) => "REJECT 成员被跳过 ×${count}";

  static String m97(count) => "规则未翻译 ×${count}";

  static String m98(version, path) => "应用托管的二进制（版本 ${version}）：${path}";

  static String m99(code) => "未知的 sing-box 消息（${code}）";

  static String m100(port, pid) =>
      "端口 ${port} 仍被上次运行遗留的 sing-box（PID ${pid}）占用，sing-box 未启动";

  static String m101(port, name, pid) =>
      "端口 ${port} 仍被 ${name}（PID ${pid}）占用，sing-box 未启动";

  static String m102(port, pid) =>
      "端口 ${port} 仍被本应用 mihomo 核心进程（PID ${pid}）占用，sing-box 未启动";

  static String m103(port) => "端口 ${port} 仍被其他程序占用（未能判定属主），sing-box 未启动";

  static String m104(port, pid) =>
      "端口 ${port} 仍被未知程序（PID ${pid}）占用，sing-box 未启动";

  static String m105(code) => "sing-box 意外退出（退出码 ${code}）";

  static String m106(port) => "sing-box 运行中，系统代理 127.0.0.1:${port}（原生配置直通）";

  static String m107(port) =>
      "sing-box 运行中（Android TUN，原生配置直通，面板 127.0.0.1:${port}）";

  static String m108(port) => "sing-box 运行中，系统代理 127.0.0.1:${port}";

  static String m109(port) => "sing-box 运行中（Android TUN，面板 127.0.0.1:${port}）";

  static String m110(port) => "sing-box 运行中，系统代理 127.0.0.1:${port}";

  static String m111(count) => "（${count} 条规则或节点未翻译，见导出说明）";

  static String m112(label) => "${label}只能是一项";

  static String m113(mbps) => "↓ ${mbps} Mbps · 单连接";

  static String m114(format, count) => "检测到：${format}，${count} 个节点";

  static String m115(error) => "订阅下载失败：${error}。请检查链接与网络后重试。";

  static String m116(error) => "导出失败：${error}。请确认保存位置可写后重试。";

  static String m117(uri) => "sing-box 配置已保存到 ${uri}";

  static String m118(error) => "导入失败：${error}。请检查配置内容后重试；若仍失败，请查看日志。";

  static String m119(error) => "文件读取失败：${error}。请确认文件未被移动或占用，并重新选择文件。";

  static String m120(error) => "无法解析：${error}。请检查内容是否完整、格式是否正确后重试。";

  static String m121(items) => "，跳过：${items}";

  static String m122(items) => "，不支持：${items}";

  static String m123(items) => "，未翻译：${items}";

  static String m124(label) => "${label}必须为URL";

  static String m125(count) => "${count} 年前";

  static String m126(count) => "${count} 年前";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "about": MessageLookupByLibrary.simpleMessage("关于"),
    "accessControl": MessageLookupByLibrary.simpleMessage("访问控制"),
    "accessControlAllowDesc": MessageLookupByLibrary.simpleMessage(
      "只允许选中应用进入VPN",
    ),
    "accessControlDisabledDesc": MessageLookupByLibrary.simpleMessage(
      "应用访问控制已关闭",
    ),
    "accessControlNotAllowDesc": MessageLookupByLibrary.simpleMessage(
      "选中应用将会被排除在VPN之外",
    ),
    "accessControlSettings": MessageLookupByLibrary.simpleMessage("访问控制设置"),
    "accessListOnlyNote": MessageLookupByLibrary.simpleMessage("仅影响本页的应用列表显示。"),
    "account": MessageLookupByLibrary.simpleMessage("账号"),
    "action": MessageLookupByLibrary.simpleMessage("操作"),
    "actionDelayTest": MessageLookupByLibrary.simpleMessage("测试全部延迟"),
    "actionDelayTesting": MessageLookupByLibrary.simpleMessage("正在测速…"),
    "actionDirectMode": MessageLookupByLibrary.simpleMessage("直连模式"),
    "actionGlobalMode": MessageLookupByLibrary.simpleMessage("全局模式"),
    "actionMode": MessageLookupByLibrary.simpleMessage("切换模式"),
    "actionProxy": MessageLookupByLibrary.simpleMessage("系统代理"),
    "actionRuleMode": MessageLookupByLibrary.simpleMessage("规则模式"),
    "actionStart": MessageLookupByLibrary.simpleMessage("启动/停止"),
    "actionTun": MessageLookupByLibrary.simpleMessage("虚拟网卡"),
    "actionUpdateProfiles": MessageLookupByLibrary.simpleMessage("更新全部配置"),
    "actionView": MessageLookupByLibrary.simpleMessage("显示/隐藏"),
    "add": MessageLookupByLibrary.simpleMessage("添加"),
    "addOverrideEntry": MessageLookupByLibrary.simpleMessage("添加覆写项"),
    "addProfile": MessageLookupByLibrary.simpleMessage("添加配置"),
    "addRule": MessageLookupByLibrary.simpleMessage("添加规则"),
    "addSsid": MessageLookupByLibrary.simpleMessage("添加SSID"),
    "additionalParameters": MessageLookupByLibrary.simpleMessage("附加参数"),
    "additionalPrefix": MessageLookupByLibrary.simpleMessage("名称前缀"),
    "additionalSuffix": MessageLookupByLibrary.simpleMessage("名称后缀"),
    "address": MessageLookupByLibrary.simpleMessage("地址"),
    "advanced": MessageLookupByLibrary.simpleMessage("高级"),
    "ageEncryptedProfile": MessageLookupByLibrary.simpleMessage("配置已加密"),
    "ageSecretKey": MessageLookupByLibrary.simpleMessage("age 私钥"),
    "ageSecretKeyRequiredTip": MessageLookupByLibrary.simpleMessage(
      "该配置已用 age 加密，需要 age 私钥才能解密",
    ),
    "agree": MessageLookupByLibrary.simpleMessage("同意"),
    "allowBypass": MessageLookupByLibrary.simpleMessage("允许应用绕过VPN"),
    "allowLan": MessageLookupByLibrary.simpleMessage("局域网代理"),
    "allowedIps": MessageLookupByLibrary.simpleMessage("允许的 IP"),
    "androidSingBoxRuntimeStatus": MessageLookupByLibrary.simpleMessage(
      "Android sing-box VPN 运行时",
    ),
    "answers": MessageLookupByLibrary.simpleMessage("应答"),
    "app": MessageLookupByLibrary.simpleMessage("应用"),
    "appAccessControl": MessageLookupByLibrary.simpleMessage("应用访问控制"),
    "appendSystemDns": MessageLookupByLibrary.simpleMessage("追加系统DNS"),
    "authorize": MessageLookupByLibrary.simpleMessage("授权"),
    "authorized": MessageLookupByLibrary.simpleMessage("已授权"),
    "auto": MessageLookupByLibrary.simpleMessage("自动"),
    "autoCheckUpdate": MessageLookupByLibrary.simpleMessage("自动检查更新"),
    "autoCloseConnections": MessageLookupByLibrary.simpleMessage("自动关闭连接"),
    "autoCloseConnectionsDesc": MessageLookupByLibrary.simpleMessage(
      "自动关闭连接会在切换代理后断开已有连接。",
    ),
    "autoLaunch": MessageLookupByLibrary.simpleMessage("自启动"),
    "autoRun": MessageLookupByLibrary.simpleMessage("自动运行"),
    "autoRunDesc": MessageLookupByLibrary.simpleMessage("自动运行会在打开应用时启动代理。"),
    "autoUpdate": MessageLookupByLibrary.simpleMessage("自动更新"),
    "autoUpdateInterval": MessageLookupByLibrary.simpleMessage("自动更新间隔"),
    "back": MessageLookupByLibrary.simpleMessage("返回"),
    "backup": MessageLookupByLibrary.simpleMessage("备份"),
    "backupAndRestore": MessageLookupByLibrary.simpleMessage("备份与恢复"),
    "backupFromNewerVersion": MessageLookupByLibrary.simpleMessage(
      "该备份来自更高版本的应用，请先更新应用再恢复",
    ),
    "backupSuccess": MessageLookupByLibrary.simpleMessage("备份成功"),
    "basicInfo": MessageLookupByLibrary.simpleMessage("基础信息"),
    "batchAdd": MessageLookupByLibrary.simpleMessage("批量添加"),
    "batchImport": MessageLookupByLibrary.simpleMessage("批量导入"),
    "batchLinkInputTip": MessageLookupByLibrary.simpleMessage("每行一个链接"),
    "batchListInputTip": MessageLookupByLibrary.simpleMessage("每行一项，也可用逗号分隔"),
    "batchMapInputTip": MessageLookupByLibrary.simpleMessage("每行一条，键和值之间用空格分隔"),
    "batchPreviewTip": m0,
    "batchUrlInputTip": MessageLookupByLibrary.simpleMessage("每行一个URL"),
    "batteryOptimizationDesc": MessageLookupByLibrary.simpleMessage(
      "忽略电池优化可保证应用在后台运行。",
    ),
    "binaryPathLabel": m1,
    "blacklistMode": MessageLookupByLibrary.simpleMessage("黑名单模式"),
    "brightness": MessageLookupByLibrary.simpleMessage("亮度"),
    "bypassDomain": MessageLookupByLibrary.simpleMessage("排除域名"),
    "bypassDomainDesc": MessageLookupByLibrary.simpleMessage(
      "排除域名仅在系统代理启用时生效。",
    ),
    "bypassPrivateRoute": MessageLookupByLibrary.simpleMessage("绕过私有路由地址"),
    "bypassPrivateRouteDesc": MessageLookupByLibrary.simpleMessage(
      "开启绕过私有路由地址后，局域网、回环和组播地址不经过虚拟网卡。",
    ),
    "cache": MessageLookupByLibrary.simpleMessage("缓存"),
    "cacheAlgorithm": MessageLookupByLibrary.simpleMessage("缓存算法"),
    "cacheCorrupt": MessageLookupByLibrary.simpleMessage("缓存已损坏，是否清空？"),
    "cacheMaxSize": MessageLookupByLibrary.simpleMessage("缓存大小"),
    "cameraPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "请在系统设置中允许访问相机以扫描二维码，或从相册选择二维码图片。",
    ),
    "cameraPermissionRequired": MessageLookupByLibrary.simpleMessage("需要相机权限"),
    "cameraUnavailable": MessageLookupByLibrary.simpleMessage("相机不可用"),
    "cancel": MessageLookupByLibrary.simpleMessage("取消"),
    "cancelSelectAll": MessageLookupByLibrary.simpleMessage("取消全选"),
    "changeModeFailedTip": MessageLookupByLibrary.simpleMessage(
      "切换模式失败，仍为原模式。请确认核心正在运行后重试。",
    ),
    "changeProxyFailedTip": MessageLookupByLibrary.simpleMessage(
      "切换代理失败，已恢复上一次的选择。请确认核心正在运行后重试。",
    ),
    "changelogBreaking": MessageLookupByLibrary.simpleMessage("重大变更"),
    "changelogFeatures": MessageLookupByLibrary.simpleMessage("新功能"),
    "changelogFixes": MessageLookupByLibrary.simpleMessage("问题修复"),
    "changelogPerformance": MessageLookupByLibrary.simpleMessage("性能优化"),
    "changelogReverts": MessageLookupByLibrary.simpleMessage("已回滚"),
    "checkCertificate": MessageLookupByLibrary.simpleMessage("校验 TLS 证书"),
    "checkCertificateDesc": MessageLookupByLibrary.simpleMessage(
      "关闭证书校验后，订阅和备份可能遭中间人攻击。",
    ),
    "checkUpdate": MessageLookupByLibrary.simpleMessage("检查更新"),
    "checkUpdateError": MessageLookupByLibrary.simpleMessage("当前应用已经是最新版了"),
    "checkUpdateFailedTip": MessageLookupByLibrary.simpleMessage(
      "无法连接 GitHub 检查更新，请检查网络后重试。",
    ),
    "cipher": MessageLookupByLibrary.simpleMessage("加密方式"),
    "clearData": MessageLookupByLibrary.simpleMessage("清除数据"),
    "clearDataAndExitTip": MessageLookupByLibrary.simpleMessage(
      "将删除所有配置、设置和本地数据，随后关闭应用。重新打开即可从头开始。",
    ),
    "clearDataFailed": m2,
    "clearSearch": MessageLookupByLibrary.simpleMessage("清除搜索"),
    "clientFingerprint": MessageLookupByLibrary.simpleMessage("客户端指纹"),
    "clipboardExport": MessageLookupByLibrary.simpleMessage("导出剪贴板"),
    "clipboardImport": MessageLookupByLibrary.simpleMessage("剪贴板导入"),
    "clipboardWriteFailed": MessageLookupByLibrary.simpleMessage(
      "无法复制到剪贴板，所选内容可能过大。请缩小所选内容后重试。",
    ),
    "close": MessageLookupByLibrary.simpleMessage("关闭"),
    "closeConnections": MessageLookupByLibrary.simpleMessage("关闭连接"),
    "color": MessageLookupByLibrary.simpleMessage("颜色"),
    "columns": MessageLookupByLibrary.simpleMessage("列数"),
    "compact": MessageLookupByLibrary.simpleMessage("紧凑"),
    "confirm": MessageLookupByLibrary.simpleMessage("确定"),
    "confirmClearAllData": MessageLookupByLibrary.simpleMessage(
      "确定要清除所有数据？将删除全部配置、设置和本地数据，随后关闭应用，且无法撤销。",
    ),
    "confirmExitWindow": MessageLookupByLibrary.simpleMessage("确定要退出当前窗口吗？"),
    "congestionController": MessageLookupByLibrary.simpleMessage("TCP 拥塞控制"),
    "congestionControllerDesc": MessageLookupByLibrary.simpleMessage(
      "TCP 拥塞控制仅在 mips 栈生效。",
    ),
    "connected": MessageLookupByLibrary.simpleMessage("已连接"),
    "connecting": MessageLookupByLibrary.simpleMessage("连接中…"),
    "connection": MessageLookupByLibrary.simpleMessage("连接"),
    "connectionFailed": MessageLookupByLibrary.simpleMessage("连接失败"),
    "connectionStats": MessageLookupByLibrary.simpleMessage("连接统计"),
    "connections": MessageLookupByLibrary.simpleMessage("连接"),
    "content": MessageLookupByLibrary.simpleMessage("内容"),
    "copy": MessageLookupByLibrary.simpleMessage("复制"),
    "copyEnvVar": MessageLookupByLibrary.simpleMessage("复制环境变量"),
    "copyLink": MessageLookupByLibrary.simpleMessage("复制链接"),
    "copySuccess": MessageLookupByLibrary.simpleMessage("复制成功"),
    "core": MessageLookupByLibrary.simpleMessage("内核"),
    "coreBlockedByPolicyTip": m3,
    "coreBlockedBySmartAppControlTip": MessageLookupByLibrary.simpleMessage(
      "Windows 智能应用控制拦截了未签名的 VesselCore.exe。请打开 Windows 安全中心 → 应用和浏览器控制 → 智能应用控制设置，选择「关闭」后重新启动 Vessel。智能应用控制关闭后无法再开启，除非重装 Windows。",
    ),
    "coreIpv6": MessageLookupByLibrary.simpleMessage("核心 IPv6"),
    "coreNotConnectedTip": MessageLookupByLibrary.simpleMessage(
      "核心未连接，请启动核心后重试",
    ),
    "coreNotRunning": m4,
    "coreStatus": MessageLookupByLibrary.simpleMessage("核心状态"),
    "coreSwitchAdminRequired": MessageLookupByLibrary.simpleMessage(
      "已开启 TUN，需要管理员权限。请以管理员身份运行应用后再次切换。",
    ),
    "coreSwitchApplyFailed": MessageLookupByLibrary.simpleMessage(
      "核心已启动，但当前配置应用失败。请稍后重试。",
    ),
    "coreSwitchApplyFailedRestored": m5,
    "coreSwitchApplying": MessageLookupByLibrary.simpleMessage("正在应用当前配置…"),
    "coreSwitchBinaryUnavailable": MessageLookupByLibrary.simpleMessage(
      "sing-box 二进制下载失败，切换已取消。请检查网络后重试，或按说明手工摆放 sing-box.exe。",
    ),
    "coreSwitchChannelUnavailable": MessageLookupByLibrary.simpleMessage(
      "sing-box 服务通道不可用，切换已取消。请重启应用后重试。",
    ),
    "coreSwitchCheckUnresponsive": MessageLookupByLibrary.simpleMessage(
      "sing-box 服务未响应配置校验，切换已取消。这不代表配置无效，请稍候重试。",
    ),
    "coreSwitchFailed": MessageLookupByLibrary.simpleMessage(
      "切换失败，原核心未受影响。请稍后重试。",
    ),
    "coreSwitchFailureDetail": m6,
    "coreSwitchNoProfile": MessageLookupByLibrary.simpleMessage(
      "没有选中的配置。请先到配置页选择一个配置，再切换核心。",
    ),
    "coreSwitchNotRenderable": m7,
    "coreSwitchPlatformUnsupported": MessageLookupByLibrary.simpleMessage(
      "当前平台暂不支持切换到 sing-box。请继续使用 mihomo 核心。",
    ),
    "coreSwitchProfileUnreadable": MessageLookupByLibrary.simpleMessage(
      "当前配置内容为空或无法读取。请检查配置后重试。",
    ),
    "coreSwitchRestoring": MessageLookupByLibrary.simpleMessage(
      "切换失败，正在恢复原核心…",
    ),
    "coreSwitchRollbackFailed": MessageLookupByLibrary.simpleMessage(
      "切换失败，且原核心也未能自动恢复。请到仪表盘手动启动核心。",
    ),
    "coreSwitchStartFailed": m8,
    "coreSwitchStartFailedRestored": m9,
    "coreSwitchStarting": m10,
    "coreSwitchStopFailed": MessageLookupByLibrary.simpleMessage(
      "当前核心未能停止，切换已取消。请稍后重试，或先在仪表盘手动停止核心后再切换。",
    ),
    "coreSwitchStopping": MessageLookupByLibrary.simpleMessage("正在停止当前核心…"),
    "coreSwitchTitle": MessageLookupByLibrary.simpleMessage("核心切换"),
    "country": MessageLookupByLibrary.simpleMessage("区域"),
    "crashDetected": MessageLookupByLibrary.simpleMessage("检测到崩溃"),
    "crashDetectedTip": m11,
    "create": MessageLookupByLibrary.simpleMessage("创建"),
    "createProfileFromUrlTip": m12,
    "currentExit": MessageLookupByLibrary.simpleMessage("当前出口"),
    "custom": MessageLookupByLibrary.simpleMessage("自定义"),
    "customIssueCoreRejected": m13,
    "customIssueDialerLoop": m14,
    "customIssueDuplicateName": m15,
    "customIssueEmptyName": MessageLookupByLibrary.simpleMessage("名称为空"),
    "customIssueGroupLoop": m16,
    "customIssueInvalidEmptyFallback": m17,
    "customIssueInvalidFilter": m18,
    "customIssueMissingDialer": m19,
    "customIssueMissingProviders": m20,
    "customIssueMissingProxies": m21,
    "customIssueNoProxySource": MessageLookupByLibrary.simpleMessage(
      "未选择任何代理或代理集，内核会拒绝该策略组",
    ),
    "customIssueReservedName": m22,
    "cut": MessageLookupByLibrary.simpleMessage("剪切"),
    "dark": MessageLookupByLibrary.simpleMessage("深色"),
    "dashboard": MessageLookupByLibrary.simpleMessage("仪表盘"),
    "databaseWriteFailedTip": MessageLookupByLibrary.simpleMessage(
      "保存更改失败，已回滚。请稍后重试；若反复出现，请重启应用后再试。",
    ),
    "daysAgo": m23,
    "daysAgoShort": m24,
    "defaultSelected": MessageLookupByLibrary.simpleMessage("默认选中"),
    "defaultText": MessageLookupByLibrary.simpleMessage("默认"),
    "delay": MessageLookupByLibrary.simpleMessage("延迟"),
    "delayFailed": MessageLookupByLibrary.simpleMessage("失败"),
    "delayStabilityFailures": m25,
    "delayStabilityRecent": m26,
    "delayTest": MessageLookupByLibrary.simpleMessage("延迟测试"),
    "delete": MessageLookupByLibrary.simpleMessage("删除"),
    "deleteMultipTip": m27,
    "deleteSsidsTip": m28,
    "deleteTip": m29,
    "desc": MessageLookupByLibrary.simpleMessage(
      "基于ClashMeta的多平台代理客户端，简单易用，开源无广告。",
    ),
    "destination": MessageLookupByLibrary.simpleMessage("目标地址"),
    "destinationGeoIP": MessageLookupByLibrary.simpleMessage("目标地理定位"),
    "destinationIPASN": MessageLookupByLibrary.simpleMessage("目标IP ASN"),
    "details": m30,
    "detectionTip": MessageLookupByLibrary.simpleMessage("依赖第三方api，仅供参考"),
    "developerMode": MessageLookupByLibrary.simpleMessage("数据维护"),
    "dialerProxy": MessageLookupByLibrary.simpleMessage("拨号代理"),
    "dialerProxyLoopStopped": m31,
    "direct": MessageLookupByLibrary.simpleMessage("直连"),
    "disableIcmpForwarding": MessageLookupByLibrary.simpleMessage("禁用ICMP转发"),
    "disableIcmpForwardingDesc": MessageLookupByLibrary.simpleMessage(
      "禁用 ICMP 转发后由虚拟网卡直接应答 ping，ping 将不再显示真实延迟。",
    ),
    "disableKeepAlive": MessageLookupByLibrary.simpleMessage("禁用 TCP 保持活动"),
    "disableUDP": MessageLookupByLibrary.simpleMessage("禁用UDP"),
    "disabled": MessageLookupByLibrary.simpleMessage("已关闭"),
    "discardChanges": MessageLookupByLibrary.simpleMessage("是否放弃更改？"),
    "disclaimer": MessageLookupByLibrary.simpleMessage("免责声明"),
    "disclaimerAcceptContent": MessageLookupByLibrary.simpleMessage(
      "一旦你安装、复制或使用本软件，即视为你已阅读并同意本声明的全部内容。如你不同意本声明的任何条款，请立即停止使用并卸载本软件。",
    ),
    "disclaimerAcceptTitle": MessageLookupByLibrary.simpleMessage("接受声明"),
    "disclaimerAcknowledgeLabel": MessageLookupByLibrary.simpleMessage(
      "我已阅读并理解此声明",
    ),
    "disclaimerAcknowledgeTip": MessageLookupByLibrary.simpleMessage(
      "为确认你已知悉，请阅读以下声明并勾选下方选项：",
    ),
    "disclaimerAcknowledgeTitle": MessageLookupByLibrary.simpleMessage("确认声明"),
    "disclaimerChangesContent": MessageLookupByLibrary.simpleMessage(
      "开发者有权随版本更新修改本声明，修改后的内容随新版本发布即生效。你在更新后继续使用本软件，即视为接受修改后的声明。",
    ),
    "disclaimerChangesTitle": MessageLookupByLibrary.simpleMessage("声明变更"),
    "disclaimerDesc": MessageLookupByLibrary.simpleMessage(
      "在使用 Vessel（以下简称“本软件”）前，请仔细阅读并充分理解本声明的全部内容。点击“同意”即表示你已阅读、理解并接受以下全部条款；如不同意，请点击“退出”并停止使用本软件。",
    ),
    "disclaimerLiabilityContent": MessageLookupByLibrary.simpleMessage(
      "在适用法律允许的最大范围内，开发者及所有贡献者均不对因使用或无法使用本软件而产生的任何直接、间接、偶然、特殊、惩罚性或后果性损害承担责任，包括但不限于数据丢失、设备损坏、网络异常、业务中断、利润损失或因此引起的任何法律纠纷，即使已被告知发生此类损害的可能性。",
    ),
    "disclaimerLiabilityTitle": MessageLookupByLibrary.simpleMessage("责任限制"),
    "disclaimerLicenseContent": MessageLookupByLibrary.simpleMessage(
      "本软件以 GPL-3.0 协议开源。你可以在遵守该协议的前提下自由使用、修改和分发本软件，但须同样以 GPL-3.0 协议开源并保留原作者的版权声明。\n\n本软件包含的第三方组件（包括 Clash.Meta 内核）分别遵循其各自的开源协议。基于本软件修改或分发的版本所产生的任何问题，与原作者无关。",
    ),
    "disclaimerLicenseTitle": MessageLookupByLibrary.simpleMessage("开源协议"),
    "disclaimerNoServiceStatement": MessageLookupByLibrary.simpleMessage(
      "本软件自身不提供任何代理服务器、节点、订阅、机场或网络接入服务，也不与任何此类服务的提供者存在合作、代理或担保关系。",
    ),
    "disclaimerPrivacyContent": MessageLookupByLibrary.simpleMessage(
      "本软件不会收集或上传你的订阅地址、节点信息、配置内容、访问的网站、连接记录、流量内容和日志，这些数据仅保存在你的设备本地，开发者无法获取。\n\n本软件只会在你使用相应功能时访问外部网络，例如更新订阅时访问你提供的订阅地址、检查更新时访问 GitHub。\n\n本软件在所有平台上均未集成任何数据统计或崩溃上报服务。",
    ),
    "disclaimerPrivacyTitle": MessageLookupByLibrary.simpleMessage("数据收集与隐私"),
    "disclaimerResponsibilityContent": MessageLookupByLibrary.simpleMessage(
      "你应自行确认使用本软件在你所在国家或地区是合法的，并对使用本软件的全部行为及其后果独立承担法律责任。\n\n你导入的订阅、节点与配置由你自行选择和判断，其来源是否合法、内容是否安全、服务是否稳定，均由你与相关提供者自行负责。",
    ),
    "disclaimerResponsibilityTitle": MessageLookupByLibrary.simpleMessage(
      "用户责任",
    ),
    "disclaimerRestateHint": MessageLookupByLibrary.simpleMessage("在此输入上述声明"),
    "disclaimerRestateMismatch": MessageLookupByLibrary.simpleMessage(
      "与声明内容不一致",
    ),
    "disclaimerRestateTip": MessageLookupByLibrary.simpleMessage(
      "为确认你已知悉，请在下方输入框中完整复述以下声明：",
    ),
    "disclaimerRestateTitle": MessageLookupByLibrary.simpleMessage("复述声明"),
    "disclaimerSoftwareContent": MessageLookupByLibrary.simpleMessage(
      "本软件是基于 Clash.Meta（mihomo）内核的开源网络代理客户端，仅提供配置管理、规则分流与流量转发等本地工具功能。",
    ),
    "disclaimerSoftwareTitle": MessageLookupByLibrary.simpleMessage("软件性质"),
    "disclaimerThirdPartyContent": MessageLookupByLibrary.simpleMessage(
      "订阅链接、配置文件、规则集、脚本、外部资源及外部链接均由第三方提供，开发者无法也不会对其合法性、准确性、安全性和可用性进行审查或担保。\n\n因使用第三方内容导致的数据泄露、财产损失、账号封禁或其他任何损失，由你与第三方自行解决，开发者不承担任何责任。",
    ),
    "disclaimerThirdPartyTitle": MessageLookupByLibrary.simpleMessage("第三方内容"),
    "disclaimerUsageContent": MessageLookupByLibrary.simpleMessage(
      "本软件仅供学习交流、技术研究等非商业用途。严禁将本软件用于任何商业目的，包括但不限于付费分发、捆绑销售、作为商业服务的组成部分或以本软件名义开展经营活动；任何商业行为均与本软件及其开发者无关。\n\n严禁将本软件用于违反你所在国家或地区法律法规的活动，包括但不限于绕过依法设置的网络访问限制、传播违法信息、实施网络攻击或侵犯他人合法权益。",
    ),
    "disclaimerUsageTitle": MessageLookupByLibrary.simpleMessage("使用限制"),
    "disclaimerWarrantyContent": MessageLookupByLibrary.simpleMessage(
      "本软件按“现状”和“可用”的原则提供，不附带任何明示或默示的担保，包括但不限于适销性、特定用途适用性、不侵权以及持续可用、无错误、无安全漏洞的担保。\n\n开发者不保证本软件能满足你的需求，也不保证本软件的运行不会中断或不会出现错误。",
    ),
    "disclaimerWarrantyTitle": MessageLookupByLibrary.simpleMessage("无担保声明"),
    "disconnected": MessageLookupByLibrary.simpleMessage("已断开"),
    "disconnecting": MessageLookupByLibrary.simpleMessage("断开中…"),
    "discoverNewVersion": MessageLookupByLibrary.simpleMessage("发现新版本"),
    "dnsHijackDesc": MessageLookupByLibrary.simpleMessage(
      "未添加时劫持所有发往 53 端口的 DNS 请求（any:53）。",
    ),
    "dnsHijacking": MessageLookupByLibrary.simpleMessage("DNS劫持"),
    "dnsMode": MessageLookupByLibrary.simpleMessage("DNS模式"),
    "dnsOverrideDesc": MessageLookupByLibrary.simpleMessage(
      "添加的项会覆写所有 URL 和文件配置的 DNS，未添加的项沿用配置自身的设置。自定义配置的 DNS 在其内容中设置。",
    ),
    "dnsQueries": MessageLookupByLibrary.simpleMessage("DNS查询"),
    "domain": MessageLookupByLibrary.simpleMessage("域名"),
    "done": MessageLookupByLibrary.simpleMessage("完成"),
    "download": MessageLookupByLibrary.simpleMessage("下载"),
    "downloadViaRoute": m32,
    "downloadingSingBox": MessageLookupByLibrary.simpleMessage(
      "正在下载 sing-box…",
    ),
    "duration": MessageLookupByLibrary.simpleMessage("时长"),
    "edit": MessageLookupByLibrary.simpleMessage("编辑"),
    "editRule": MessageLookupByLibrary.simpleMessage("编辑规则"),
    "editSsid": MessageLookupByLibrary.simpleMessage("编辑SSID"),
    "editorUnavailable": MessageLookupByLibrary.simpleMessage("编辑器不可用"),
    "elapsed": MessageLookupByLibrary.simpleMessage("耗时"),
    "emptyFallback": MessageLookupByLibrary.simpleMessage("空组兜底"),
    "emptyTip": m33,
    "en": MessageLookupByLibrary.simpleMessage("英语"),
    "enabled": MessageLookupByLibrary.simpleMessage("已开启"),
    "entries": MessageLookupByLibrary.simpleMessage("个条目"),
    "error": MessageLookupByLibrary.simpleMessage("错误"),
    "errorDetails": MessageLookupByLibrary.simpleMessage("错误详情"),
    "es": MessageLookupByLibrary.simpleMessage("西班牙语"),
    "exclude": MessageLookupByLibrary.simpleMessage("从最近任务中隐藏"),
    "excludeDstPort": MessageLookupByLibrary.simpleMessage("排除目标端口"),
    "excludeDstPortDesc": MessageLookupByLibrary.simpleMessage(
      "发往这些目标端口的流量不经过虚拟网卡。",
    ),
    "excludeFilter": MessageLookupByLibrary.simpleMessage("排除筛选"),
    "excludeInterface": MessageLookupByLibrary.simpleMessage("排除网卡"),
    "excludeInterfaceDesc": MessageLookupByLibrary.simpleMessage(
      "从这些网卡（如 docker0）进入的流量不经过虚拟网卡。",
    ),
    "excludeSrcPort": MessageLookupByLibrary.simpleMessage("排除源端口"),
    "excludeSrcPortDesc": MessageLookupByLibrary.simpleMessage(
      "源端口为这些端口的流量不经过虚拟网卡。",
    ),
    "excludeSsids": MessageLookupByLibrary.simpleMessage("排除SSIDs"),
    "excludeSsidsDesc": MessageLookupByLibrary.simpleMessage(
      "连接到被排除 SSID 的 Wi-Fi 时，将会自动切换应用运行状态。",
    ),
    "excludeUid": MessageLookupByLibrary.simpleMessage("排除用户 ID"),
    "excludeUidDesc": MessageLookupByLibrary.simpleMessage(
      "这些用户 ID 的进程产生的流量不经过虚拟网卡。",
    ),
    "existsTip": m34,
    "exit": MessageLookupByLibrary.simpleMessage("退出"),
    "exitFullScreen": MessageLookupByLibrary.simpleMessage("退出全屏"),
    "expectedStatus": MessageLookupByLibrary.simpleMessage("预期状态"),
    "expireTime": MessageLookupByLibrary.simpleMessage("到期时间"),
    "exportFile": MessageLookupByLibrary.simpleMessage("导出文件"),
    "exportLogs": MessageLookupByLibrary.simpleMessage("导出日志"),
    "exportSuccess": MessageLookupByLibrary.simpleMessage("导出成功"),
    "externalController": MessageLookupByLibrary.simpleMessage("外部控制器"),
    "externalControllerDesc": MessageLookupByLibrary.simpleMessage(
      "外部控制器开启后，可通过 9090 端口控制内核。",
    ),
    "externalControllerSecret": MessageLookupByLibrary.simpleMessage("外部控制器密钥"),
    "externalLink": MessageLookupByLibrary.simpleMessage("外部链接"),
    "extraLarge": MessageLookupByLibrary.simpleMessage("超大"),
    "failedCount": m35,
    "failedItem": m36,
    "fakeipFilter": MessageLookupByLibrary.simpleMessage("Fake-IP过滤"),
    "fakeipFilterMode": MessageLookupByLibrary.simpleMessage("Fake-IP过滤模式"),
    "fakeipFilterModeDesc": MessageLookupByLibrary.simpleMessage(
      "Fake-IP 过滤模式中，blacklist 排除匹配项，whitelist 仅用于匹配项，rule 按规则匹配。",
    ),
    "fakeipRange": MessageLookupByLibrary.simpleMessage("Fake-IP范围"),
    "fakeipRange6": MessageLookupByLibrary.simpleMessage("Fake-IP范围（IPv6）"),
    "fakeipTtl": MessageLookupByLibrary.simpleMessage("Fake-IP TTL"),
    "fallbackFilter": MessageLookupByLibrary.simpleMessage("Fallback过滤"),
    "file": MessageLookupByLibrary.simpleMessage("文件"),
    "fileDesc": MessageLookupByLibrary.simpleMessage("直接上传配置文件"),
    "fileIsUpdate": MessageLookupByLibrary.simpleMessage("文件有修改，是否保存修改"),
    "filter": MessageLookupByLibrary.simpleMessage("筛选"),
    "filters": MessageLookupByLibrary.simpleMessage("筛选"),
    "findProcessMode": MessageLookupByLibrary.simpleMessage("查找进程"),
    "firstRunImportHint": MessageLookupByLibrary.simpleMessage(
      "第一步：导入订阅链接或配置文件。",
    ),
    "followSystem": MessageLookupByLibrary.simpleMessage("跟随系统"),
    "fontSize": MessageLookupByLibrary.simpleMessage("大小"),
    "forceDnsMapping": MessageLookupByLibrary.simpleMessage("强制DNS映射"),
    "forceDomain": MessageLookupByLibrary.simpleMessage("强制嗅探域名"),
    "forceRestartCoreTip": MessageLookupByLibrary.simpleMessage("您确定要强制重启核心吗？"),
    "fr": MessageLookupByLibrary.simpleMessage("法语"),
    "general": MessageLookupByLibrary.simpleMessage("常规"),
    "geoResources": MessageLookupByLibrary.simpleMessage("Geo"),
    "geoSkipped": m37,
    "geoUpdated": m38,
    "geodataLoader": MessageLookupByLibrary.simpleMessage("Geo低内存模式"),
    "global": MessageLookupByLibrary.simpleMessage("全局"),
    "go": MessageLookupByLibrary.simpleMessage("前往"),
    "goDownload": MessageLookupByLibrary.simpleMessage("前往下载"),
    "grid": MessageLookupByLibrary.simpleMessage("网格"),
    "hasCacheChange": MessageLookupByLibrary.simpleMessage("是否缓存修改"),
    "healthCheck": MessageLookupByLibrary.simpleMessage("健康检查"),
    "helperCorruptTip": MessageLookupByLibrary.simpleMessage(
      "Helper 服务不可用，无法启用 TUN 模式，请重新安装 Vessel。",
    ),
    "hex": MessageLookupByLibrary.simpleMessage("十六进制"),
    "hideIp": MessageLookupByLibrary.simpleMessage("隐藏 IP"),
    "hidePassword": MessageLookupByLibrary.simpleMessage("隐藏密码"),
    "hideTimeoutProxies": MessageLookupByLibrary.simpleMessage("隐藏超时代理"),
    "hideTimeoutProxiesDesc": MessageLookupByLibrary.simpleMessage(
      "不显示上次延迟测试超时的代理",
    ),
    "hopInterval": MessageLookupByLibrary.simpleMessage("跳跃间隔"),
    "host": MessageLookupByLibrary.simpleMessage("主机"),
    "hours": MessageLookupByLibrary.simpleMessage("小时"),
    "hoursAgo": m39,
    "hoursAgoShort": m40,
    "hue": MessageLookupByLibrary.simpleMessage("色相"),
    "icon": MessageLookupByLibrary.simpleMessage("图标"),
    "iconRecords": MessageLookupByLibrary.simpleMessage("图标记录"),
    "ignoreBatteryOptimization": MessageLookupByLibrary.simpleMessage("忽略电池优化"),
    "importFile": MessageLookupByLibrary.simpleMessage("通过文件导入"),
    "importFromLink": MessageLookupByLibrary.simpleMessage("从链接导入"),
    "importingProfile": MessageLookupByLibrary.simpleMessage("正在导入配置…"),
    "inUse": MessageLookupByLibrary.simpleMessage("使用中"),
    "inbound": MessageLookupByLibrary.simpleMessage("入站"),
    "includeInterface": MessageLookupByLibrary.simpleMessage("包含网卡"),
    "includeInterfaceDesc": MessageLookupByLibrary.simpleMessage(
      "只有从包含网卡进入的流量经过虚拟网卡，设置后排除网卡不再生效。",
    ),
    "includeUid": MessageLookupByLibrary.simpleMessage("包含用户 ID"),
    "includeUidDesc": MessageLookupByLibrary.simpleMessage(
      "只有这些用户 ID 的进程产生的流量经过虚拟网卡。",
    ),
    "infiniteTime": MessageLookupByLibrary.simpleMessage("长期有效"),
    "init": MessageLookupByLibrary.simpleMessage("初始化"),
    "initFailed": MessageLookupByLibrary.simpleMessage("启动失败"),
    "initFailedTip": MessageLookupByLibrary.simpleMessage(
      "Vessel 启动时出错，无法继续运行。可以复制错误详情用于反馈；如果问题反复出现，清除数据后通常可以重新启动。",
    ),
    "initiator": MessageLookupByLibrary.simpleMessage("发起方"),
    "inputRuleContent": MessageLookupByLibrary.simpleMessage("输入规则内容"),
    "installedAppsPermissionDeniedMessage":
        MessageLookupByLibrary.simpleMessage(
          "读取应用列表权限已被拒绝，无法获取已安装的应用。请前往系统设置手动开启。",
        ),
    "installedAppsPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "当前系统在授权前不会提供已安装的应用列表，授权后即可配置分应用代理。",
    ),
    "installedAppsPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "需要读取应用列表权限",
    ),
    "intelligentSelected": MessageLookupByLibrary.simpleMessage("智能选择"),
    "interfaceName": MessageLookupByLibrary.simpleMessage("网卡名称"),
    "interfaceNameDesc": MessageLookupByLibrary.simpleMessage(
      "网卡名称为出站连接使用的网卡。",
    ),
    "interfaceNameMode": MessageLookupByLibrary.simpleMessage("出站网卡"),
    "interfaceNameModeClear": MessageLookupByLibrary.simpleMessage("清空"),
    "interfaceNameModeCustom": MessageLookupByLibrary.simpleMessage("自定义"),
    "interfaceNameModeFollow": MessageLookupByLibrary.simpleMessage("跟随配置"),
    "internet": MessageLookupByLibrary.simpleMessage("互联网"),
    "interval": MessageLookupByLibrary.simpleMessage("间隔"),
    "invalidBackupFile": MessageLookupByLibrary.simpleMessage(
      "无效备份文件。请选择由本应用导出的备份文件后重试。",
    ),
    "invalidCidrContent": MessageLookupByLibrary.simpleMessage(
      "请输入 CIDR 格式的 IP 段，如 192.168.0.0/16",
    ),
    "invalidDscpContent": MessageLookupByLibrary.simpleMessage(
      "DSCP 标记不能超过 63",
    ),
    "invalidIconSet": MessageLookupByLibrary.simpleMessage("不是有效的图标集"),
    "invalidLinkTip": MessageLookupByLibrary.simpleMessage(
      "不是有效的订阅链接或代理分享链接。请粘贴完整的订阅链接或代理分享链接后重试。",
    ),
    "invalidListenContent": MessageLookupByLibrary.simpleMessage(
      "请输入地址和端口，如 0.0.0.0:1053",
    ),
    "invalidNetworkContent": MessageLookupByLibrary.simpleMessage(
      "仅支持 tcp 或 udp",
    ),
    "invalidPolicy": m41,
    "invalidProfileQrcode": MessageLookupByLibrary.simpleMessage(
      "该二维码不包含配置文件链接。请扫描包含订阅或配置链接的二维码，或改用链接导入。",
    ),
    "invalidRangeContent": MessageLookupByLibrary.simpleMessage(
      "请输入数字或范围，如 80 或 8000-9000，多个用 / 分隔",
    ),
    "invalidRuleSet": m42,
    "invalidSubRule": m43,
    "ipAddress": MessageLookupByLibrary.simpleMessage("IP 地址"),
    "ipAsn": MessageLookupByLibrary.simpleMessage("ASN"),
    "ipExit": MessageLookupByLibrary.simpleMessage("出口"),
    "ipFlagAbuser": MessageLookupByLibrary.simpleMessage("滥用记录"),
    "ipFlagProxy": MessageLookupByLibrary.simpleMessage("代理"),
    "ipFlagTor": MessageLookupByLibrary.simpleMessage("Tor"),
    "ipFlagVpn": MessageLookupByLibrary.simpleMessage("VPN"),
    "ipFlags": MessageLookupByLibrary.simpleMessage("命中标记"),
    "ipOrganization": MessageLookupByLibrary.simpleMessage("组织"),
    "ipQualityFailed": MessageLookupByLibrary.simpleMessage("类型查询失败"),
    "ipQualityGood": MessageLookupByLibrary.simpleMessage("优"),
    "ipQualityLevel": MessageLookupByLibrary.simpleMessage("等级"),
    "ipQualityNormal": MessageLookupByLibrary.simpleMessage("普通"),
    "ipQualityRetry": MessageLookupByLibrary.simpleMessage("重新查询"),
    "ipQualityRisky": MessageLookupByLibrary.simpleMessage("风险"),
    "ipQualitySource": MessageLookupByLibrary.simpleMessage("采用来源"),
    "ipQualitySources": MessageLookupByLibrary.simpleMessage("各来源"),
    "ipSourceIpMismatch": MessageLookupByLibrary.simpleMessage("出站 IP 不一致"),
    "ipSourceNoType": MessageLookupByLibrary.simpleMessage("无法判定类型"),
    "ipSourceRateLimited": MessageLookupByLibrary.simpleMessage("限流"),
    "ipType": MessageLookupByLibrary.simpleMessage("类型"),
    "ipTypeBusiness": MessageLookupByLibrary.simpleMessage("商业"),
    "ipTypeHosting": MessageLookupByLibrary.simpleMessage("机房"),
    "ipTypeMobile": MessageLookupByLibrary.simpleMessage("移动网络"),
    "ipTypeResidential": MessageLookupByLibrary.simpleMessage("住宅"),
    "ipVersion": MessageLookupByLibrary.simpleMessage("IP 版本"),
    "ipv6Desc": MessageLookupByLibrary.simpleMessage("开启 IPv6 后才会接收 IPv6 流量。"),
    "ipv6InboundDesc": MessageLookupByLibrary.simpleMessage(
      "开启 IPv6 后，VPN 允许 IPv6 入站。",
    ),
    "ipv6Timeout": MessageLookupByLibrary.simpleMessage("IPv6超时（毫秒）"),
    "itemsCount": m44,
    "ja": MessageLookupByLibrary.simpleMessage("日语"),
    "justNow": MessageLookupByLibrary.simpleMessage("刚刚"),
    "keepAliveIdle": MessageLookupByLibrary.simpleMessage("TCP 保持活动空闲时间"),
    "keepAliveIntervalDesc": MessageLookupByLibrary.simpleMessage("TCP保持活动间隔"),
    "kernel": MessageLookupByLibrary.simpleMessage("内核"),
    "key": MessageLookupByLibrary.simpleMessage("键"),
    "ko": MessageLookupByLibrary.simpleMessage("韩语"),
    "label": MessageLookupByLibrary.simpleMessage("标签"),
    "language": MessageLookupByLibrary.simpleMessage("语言"),
    "large": MessageLookupByLibrary.simpleMessage("大"),
    "launchInterrupted": MessageLookupByLibrary.simpleMessage("启动未完成"),
    "launchInterruptedTip": MessageLookupByLibrary.simpleMessage(
      "应用上次在启动过程中意外退出。已跳过本次自动配置，你可以手动启动重试。",
    ),
    "light": MessageLookupByLibrary.simpleMessage("浅色"),
    "lineIssueTip": m45,
    "lineWrap": MessageLookupByLibrary.simpleMessage("自动换行"),
    "link": MessageLookupByLibrary.simpleMessage("链接"),
    "linkDesc": MessageLookupByLibrary.simpleMessage("通过订阅链接或代理分享链接获取配置文件"),
    "liquidGlass": MessageLookupByLibrary.simpleMessage("液态玻璃"),
    "listDisplay": MessageLookupByLibrary.simpleMessage("列表显示"),
    "listen": MessageLookupByLibrary.simpleMessage("监听"),
    "listenRoutingMark": MessageLookupByLibrary.simpleMessage("监听路由标记"),
    "listenRoutingMarkDesc": MessageLookupByLibrary.simpleMessage(
      "监听路由标记仅在 Linux 生效。",
    ),
    "liveConnections": MessageLookupByLibrary.simpleMessage("实时连接"),
    "loading": MessageLookupByLibrary.simpleMessage("加载中…"),
    "local": MessageLookupByLibrary.simpleMessage("本地"),
    "localNetworkDeniedTip": MessageLookupByLibrary.simpleMessage(
      "本地网络权限被拒绝：已改用 gvisor 栈，局域网无法访问。",
    ),
    "locationPermission": MessageLookupByLibrary.simpleMessage("位置权限"),
    "locationPermissionDeniedMessage": MessageLookupByLibrary.simpleMessage(
      "位置权限已被拒绝，无法获取当前 Wi-Fi 名称。请前往系统设置手动开启位置权限。",
    ),
    "locationPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "根据系统要求，获取Wi-Fi名称需要您授予位置权限。Android 上请选择“始终允许”，否则应用在后台时无法获取 Wi-Fi 名称。",
    ),
    "locationPermissionGuide": m46,
    "locationPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "需要位置权限",
    ),
    "log": MessageLookupByLibrary.simpleMessage("日志"),
    "logLevel": MessageLookupByLibrary.simpleMessage("日志等级"),
    "logcat": MessageLookupByLibrary.simpleMessage("日志捕获"),
    "logcatDesc": MessageLookupByLibrary.simpleMessage("关闭日志捕获会隐藏日志入口。"),
    "logs": MessageLookupByLibrary.simpleMessage("日志"),
    "logsAndDiagnostics": MessageLookupByLibrary.simpleMessage("日志与诊断"),
    "logsRetentionNote": m47,
    "loopback": MessageLookupByLibrary.simpleMessage("UWP 回环解锁"),
    "loose": MessageLookupByLibrary.simpleMessage("宽松"),
    "mainScreen": MessageLookupByLibrary.simpleMessage("主屏"),
    "matchCase": MessageLookupByLibrary.simpleMessage("区分大小写"),
    "matchSourceIp": MessageLookupByLibrary.simpleMessage("匹配来源IP"),
    "matchTarget": MessageLookupByLibrary.simpleMessage("MATCH-TARGET"),
    "maxFailedTimes": MessageLookupByLibrary.simpleMessage("最大失败次数"),
    "maxLengthTip": m48,
    "maximize": MessageLookupByLibrary.simpleMessage("最大化"),
    "memoryInfo": MessageLookupByLibrary.simpleMessage("内存信息"),
    "mihomoOnly": MessageLookupByLibrary.simpleMessage("仅 mihomo 生效"),
    "mihomoOnlyNote": MessageLookupByLibrary.simpleMessage("仅在核心为 mihomo 时生效。"),
    "minimize": MessageLookupByLibrary.simpleMessage("最小化"),
    "minimizeOnExit": MessageLookupByLibrary.simpleMessage("退出时最小化"),
    "minutes": MessageLookupByLibrary.simpleMessage("分钟"),
    "minutesAgo": m49,
    "minutesAgoShort": m50,
    "mode": MessageLookupByLibrary.simpleMessage("模式"),
    "monthsAgo": m51,
    "monthsAgoShort": m52,
    "more": MessageLookupByLibrary.simpleMessage("更多"),
    "name": MessageLookupByLibrary.simpleMessage("名称"),
    "nameResolution": MessageLookupByLibrary.simpleMessage("解析"),
    "network": MessageLookupByLibrary.simpleMessage("网络"),
    "networkAccessDeniedError": m53,
    "networkBadResponseError": m54,
    "networkCancelledError": MessageLookupByLibrary.simpleMessage("请求已取消"),
    "networkConnectionError": MessageLookupByLibrary.simpleMessage(
      "无法连接到服务器，请检查网络连接或代理设置",
    ),
    "networkHostLookupError": MessageLookupByLibrary.simpleMessage(
      "无法解析服务器地址，请确认链接正确且 DNS 可用",
    ),
    "networkNotFoundError": m55,
    "networkRateLimitedError": MessageLookupByLibrary.simpleMessage(
      "请求过于频繁（HTTP 429），请稍后再试",
    ),
    "networkRequestFailed": m56,
    "networkServerError": m57,
    "networkSpeed": MessageLookupByLibrary.simpleMessage("网络速度"),
    "networkTakeover": MessageLookupByLibrary.simpleMessage("网络接管"),
    "networkTimeoutError": MessageLookupByLibrary.simpleMessage(
      "请求超时，请检查网络或代理后重试",
    ),
    "networkTlsError": MessageLookupByLibrary.simpleMessage(
      "安全连接失败，服务器证书可能无效，或连接被拦截。请确认链接正确、系统时间准确后重试。",
    ),
    "nextMatch": MessageLookupByLibrary.simpleMessage("下一个匹配"),
    "noData": MessageLookupByLibrary.simpleMessage("暂无数据"),
    "noLongerRemind": MessageLookupByLibrary.simpleMessage("不再提示"),
    "noNetworkApp": MessageLookupByLibrary.simpleMessage("无网络应用"),
    "noProfileSelected": MessageLookupByLibrary.simpleMessage("未选择配置"),
    "noResolve": MessageLookupByLibrary.simpleMessage("不解析IP"),
    "noResolveHostname": MessageLookupByLibrary.simpleMessage("不解析主机名"),
    "noSearchResults": MessageLookupByLibrary.simpleMessage("没有匹配的结果"),
    "nodes": MessageLookupByLibrary.simpleMessage("节点"),
    "none": MessageLookupByLibrary.simpleMessage("无"),
    "notRunning": MessageLookupByLibrary.simpleMessage("未运行"),
    "notSelectedTip": MessageLookupByLibrary.simpleMessage("当前代理组无法选中"),
    "nullProfileDesc": MessageLookupByLibrary.simpleMessage("添加一个配置文件后即可开始使用"),
    "nullTip": m58,
    "numberRangeTip": m59,
    "numberTip": m60,
    "obfs": MessageLookupByLibrary.simpleMessage("混淆"),
    "obfsHost": MessageLookupByLibrary.simpleMessage("混淆主机"),
    "obfsMode": MessageLookupByLibrary.simpleMessage("混淆模式"),
    "obfsParam": MessageLookupByLibrary.simpleMessage("混淆参数"),
    "obfsPassword": MessageLookupByLibrary.simpleMessage("混淆密码"),
    "onDemand": MessageLookupByLibrary.simpleMessage("按需运行"),
    "onlyStatisticsProxy": MessageLookupByLibrary.simpleMessage("仅统计代理流量"),
    "optional": MessageLookupByLibrary.simpleMessage("可选"),
    "options": MessageLookupByLibrary.simpleMessage("选项"),
    "other": MessageLookupByLibrary.simpleMessage("其他"),
    "outbound": MessageLookupByLibrary.simpleMessage("出站"),
    "outboundIp": MessageLookupByLibrary.simpleMessage("出站 IP"),
    "outboundProbeFailed": MessageLookupByLibrary.simpleMessage("出口探测失败"),
    "outboundProbeFailedNextStep": MessageLookupByLibrary.simpleMessage(
      "核心仍在运行，可能是探测目标不可达。重试探测，或切换节点后再试。",
    ),
    "overrideEntries": MessageLookupByLibrary.simpleMessage("覆写项"),
    "parsePureIp": MessageLookupByLibrary.simpleMessage("解析纯IP"),
    "password": MessageLookupByLibrary.simpleMessage("密码"),
    "paste": MessageLookupByLibrary.simpleMessage("粘贴"),
    "pickFromAlbum": MessageLookupByLibrary.simpleMessage("从相册选择"),
    "pinWindow": MessageLookupByLibrary.simpleMessage("窗口置顶"),
    "pleaseUploadValidQrcode": MessageLookupByLibrary.simpleMessage(
      "请上传有效的二维码",
    ),
    "plugin": MessageLookupByLibrary.simpleMessage("插件"),
    "pluginHost": MessageLookupByLibrary.simpleMessage("插件主机"),
    "pluginMode": MessageLookupByLibrary.simpleMessage("插件模式"),
    "ports": MessageLookupByLibrary.simpleMessage("端口"),
    "preSharedKey": MessageLookupByLibrary.simpleMessage("预共享密钥"),
    "prerequisites": MessageLookupByLibrary.simpleMessage("前置条件"),
    "previousMatch": MessageLookupByLibrary.simpleMessage("上一个匹配"),
    "privateKey": MessageLookupByLibrary.simpleMessage("私钥"),
    "privateKeyPassphrase": MessageLookupByLibrary.simpleMessage("私钥密码"),
    "process": MessageLookupByLibrary.simpleMessage("进程"),
    "profile": MessageLookupByLibrary.simpleMessage("配置"),
    "profileAutoUpdateIntervalInvalidValidationDesc":
        MessageLookupByLibrary.simpleMessage("请输入有效间隔时间格式。请输入大于 0 的分钟数，例如 60。"),
    "profileAutoUpdateIntervalNullValidationDesc":
        MessageLookupByLibrary.simpleMessage("请输入自动更新间隔时间"),
    "profileCoreAndroidNote": MessageLookupByLibrary.simpleMessage(
      "Android 由 sing-box VPN 运行时接管。",
    ),
    "profileCoreWindowsNote": MessageLookupByLibrary.simpleMessage(
      "Windows 下由 sing-box 子进程运行，需先放好二进制。",
    ),
    "profileDeleted": m61,
    "profileHasUpdate": MessageLookupByLibrary.simpleMessage(
      "配置文件已经修改，是否关闭自动更新？",
    ),
    "profileImportedNextStepCurrent": MessageLookupByLibrary.simpleMessage(
      "已设为当前配置，回到主屏点圆环即可连接。",
    ),
    "profileImportedNextStepOther": MessageLookupByLibrary.simpleMessage(
      "可在订阅页点选切换使用。",
    ),
    "profileImportedSummary": m62,
    "profileImportedSummaryUnknown": m63,
    "profileNameNullValidationDesc": MessageLookupByLibrary.simpleMessage(
      "请输入配置名称",
    ),
    "profileUrlInvalidValidationDesc": MessageLookupByLibrary.simpleMessage(
      "请输入有效配置URL。例如 https://example.com/subscription，请确认链接完整后重试。",
    ),
    "profileUrlNullValidationDesc": MessageLookupByLibrary.simpleMessage(
      "请输入配置URL",
    ),
    "profiles": MessageLookupByLibrary.simpleMessage("配置"),
    "profilesImportedCount": m64,
    "profilesSort": MessageLookupByLibrary.simpleMessage("配置排序"),
    "project": MessageLookupByLibrary.simpleMessage("项目"),
    "protocol": MessageLookupByLibrary.simpleMessage("协议"),
    "protocolParam": MessageLookupByLibrary.simpleMessage("协议参数"),
    "proxies": MessageLookupByLibrary.simpleMessage("代理"),
    "proxiesProfileLabel": m65,
    "proxyGroup": MessageLookupByLibrary.simpleMessage("策略组"),
    "proxyProviders": MessageLookupByLibrary.simpleMessage("代理集"),
    "proxySettings": MessageLookupByLibrary.simpleMessage("代理与测速"),
    "proxyType": MessageLookupByLibrary.simpleMessage("代理类型"),
    "pruneCache": MessageLookupByLibrary.simpleMessage("修剪缓存"),
    "pruneCacheDone": m66,
    "pruneCacheTip": MessageLookupByLibrary.simpleMessage(
      "修剪不被任何配置或提供者引用的孤儿缓存文件？被引用的文件会保留。",
    ),
    "publicKey": MessageLookupByLibrary.simpleMessage("公钥"),
    "pureBlack": MessageLookupByLibrary.simpleMessage("纯黑"),
    "pureBlackMode": MessageLookupByLibrary.simpleMessage("纯黑模式"),
    "qrcode": MessageLookupByLibrary.simpleMessage("二维码"),
    "qrcodeDesc": MessageLookupByLibrary.simpleMessage("扫描二维码获取配置文件"),
    "quickActions": MessageLookupByLibrary.simpleMessage("快捷操作"),
    "quickEdit": MessageLookupByLibrary.simpleMessage("快速编辑"),
    "recentRequests": MessageLookupByLibrary.simpleMessage("最近请求"),
    "redo": MessageLookupByLibrary.simpleMessage("重做"),
    "regex": MessageLookupByLibrary.simpleMessage("正则"),
    "remote": MessageLookupByLibrary.simpleMessage("远程"),
    "remoteDestination": MessageLookupByLibrary.simpleMessage("远程目标"),
    "remoteDnsResolve": MessageLookupByLibrary.simpleMessage("远程 DNS 解析"),
    "remove": MessageLookupByLibrary.simpleMessage("移除"),
    "rename": MessageLookupByLibrary.simpleMessage("重命名"),
    "replace": MessageLookupByLibrary.simpleMessage("替换"),
    "replaceAll": MessageLookupByLibrary.simpleMessage("全部替换"),
    "request": MessageLookupByLibrary.simpleMessage("请求"),
    "requests": MessageLookupByLibrary.simpleMessage("请求"),
    "requestsAndUpdates": MessageLookupByLibrary.simpleMessage("请求与更新"),
    "required": MessageLookupByLibrary.simpleMessage("必填"),
    "reset": MessageLookupByLibrary.simpleMessage("重置"),
    "resetPageChangesTip": MessageLookupByLibrary.simpleMessage(
      "当前页面存在更改，确定重置吗？",
    ),
    "resetSettings": MessageLookupByLibrary.simpleMessage("恢复默认设置"),
    "resetSettingsDataDesc": MessageLookupByLibrary.simpleMessage(
      "订阅、配置与账户数据不受影响。",
    ),
    "resetSettingsDesc": MessageLookupByLibrary.simpleMessage(
      "将把全部设置恢复为默认（出厂最优默认）。",
    ),
    "resetSettingsDone": MessageLookupByLibrary.simpleMessage("已恢复默认设置"),
    "resetSettingsReconnectDesc": MessageLookupByLibrary.simpleMessage(
      "正在运行的连接会断开，并以默认设置重新连接。",
    ),
    "resourceUpdateInterval": MessageLookupByLibrary.simpleMessage("自动更新间隔"),
    "resourceUpdateIntervalTip": MessageLookupByLibrary.simpleMessage(
      "自动更新间隔必须大于0",
    ),
    "resources": MessageLookupByLibrary.simpleMessage("资源"),
    "respectRules": MessageLookupByLibrary.simpleMessage("遵守规则"),
    "respectRulesDesc": MessageLookupByLibrary.simpleMessage(
      "遵守规则使 DNS 连接遵守规则，需配置 Proxy Server Nameserver。",
    ),
    "restart": MessageLookupByLibrary.simpleMessage("重启"),
    "restartCoreTip": MessageLookupByLibrary.simpleMessage("您确定要重启核心吗？"),
    "restore": MessageLookupByLibrary.simpleMessage("恢复"),
    "restoreAllData": MessageLookupByLibrary.simpleMessage("恢复所有数据"),
    "restoreConvertedProfiles": m67,
    "restoreDefaults": MessageLookupByLibrary.simpleMessage("恢复默认"),
    "restoreOnlyConfig": MessageLookupByLibrary.simpleMessage("仅恢复配置文件"),
    "restoreOverwriteAllTip": MessageLookupByLibrary.simpleMessage(
      "恢复将用备份覆盖全部当前数据（配置与设置），被覆盖的数据无法找回。执行前会先保存当前数据的快照，可用于回退。确定继续吗？",
    ),
    "restoreOverwriteProfilesTip": MessageLookupByLibrary.simpleMessage(
      "恢复将用备份中的配置文件覆盖当前配置，被覆盖的配置无法找回。执行前会先保存当前数据的快照，可用于回退。确定继续吗？",
    ),
    "restoreSnapshotSaved": m68,
    "restoreSuccess": MessageLookupByLibrary.simpleMessage("恢复成功"),
    "restoreUnconvertedProfiles": m69,
    "result": MessageLookupByLibrary.simpleMessage("结果"),
    "retry": MessageLookupByLibrary.simpleMessage("重试"),
    "retryProbe": MessageLookupByLibrary.simpleMessage("重试探测"),
    "routeAddress": MessageLookupByLibrary.simpleMessage("路由地址"),
    "routeExcludeAddress": MessageLookupByLibrary.simpleMessage("排除路由地址"),
    "routingTemplateDefault": MessageLookupByLibrary.simpleMessage("Vessel 默认"),
    "routingTemplateKeepOriginal": MessageLookupByLibrary.simpleMessage(
      "保留原配置",
    ),
    "ru": MessageLookupByLibrary.simpleMessage("俄语"),
    "rule": MessageLookupByLibrary.simpleMessage("规则"),
    "ruleActionAndDesc": MessageLookupByLibrary.simpleMessage("逻辑规则 AND"),
    "ruleActionDomainDesc": MessageLookupByLibrary.simpleMessage("匹配完整域名"),
    "ruleActionDomainKeywordDesc": MessageLookupByLibrary.simpleMessage(
      "匹配域名关键字",
    ),
    "ruleActionDomainRegexDesc": MessageLookupByLibrary.simpleMessage(
      "使用域名正则表达式匹配",
    ),
    "ruleActionDomainSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "匹配域名后缀",
    ),
    "ruleActionDomainWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "通配符匹配，仅支持*和?通配符",
    ),
    "ruleActionDscpDesc": MessageLookupByLibrary.simpleMessage(
      "匹配DSCP标记（仅限 tproxy udp 入站）",
    ),
    "ruleActionDstPortDesc": MessageLookupByLibrary.simpleMessage("匹配请求目标端口范围"),
    "ruleActionGeoipDesc": MessageLookupByLibrary.simpleMessage("匹配 IP 所属国家代码"),
    "ruleActionGeositeDesc": MessageLookupByLibrary.simpleMessage(
      "匹配 Geosite 内的域名",
    ),
    "ruleActionInNameDesc": MessageLookupByLibrary.simpleMessage("匹配入站名称"),
    "ruleActionInPortDesc": MessageLookupByLibrary.simpleMessage("匹配入站端口"),
    "ruleActionInTypeDesc": MessageLookupByLibrary.simpleMessage("匹配入站类型"),
    "ruleActionInUserDesc": MessageLookupByLibrary.simpleMessage(
      "匹配入站用户名，支持使用 / 分隔多个用户名",
    ),
    "ruleActionIpAsnDesc": MessageLookupByLibrary.simpleMessage("匹配 IP 所属 ASN"),
    "ruleActionIpCidr6Desc": MessageLookupByLibrary.simpleMessage(
      "匹配 IP 地址范围，IP-CIDR6 只是一个别名",
    ),
    "ruleActionIpCidrDesc": MessageLookupByLibrary.simpleMessage("匹配 IP 地址范围"),
    "ruleActionIpSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "匹配 IP 后缀范围",
    ),
    "ruleActionMatchDesc": MessageLookupByLibrary.simpleMessage("匹配所有请求，无需条件"),
    "ruleActionNetworkDesc": MessageLookupByLibrary.simpleMessage("匹配TCP或者UDP"),
    "ruleActionNotDesc": MessageLookupByLibrary.simpleMessage("逻辑规则 NOT"),
    "ruleActionOrDesc": MessageLookupByLibrary.simpleMessage("逻辑规则 OR"),
    "ruleActionProcessNameDesc": MessageLookupByLibrary.simpleMessage(
      "使用进程匹配，在Android平台可以匹配包名",
    ),
    "ruleActionProcessNameRegexDesc": MessageLookupByLibrary.simpleMessage(
      "使用进程名称正则表达式匹配，在Android平台可以匹配包名",
    ),
    "ruleActionProcessNameWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "使用进程名称通配符匹配，仅支持*和?通配符",
    ),
    "ruleActionProcessPathDesc": MessageLookupByLibrary.simpleMessage(
      "使用完整进程路径匹配",
    ),
    "ruleActionProcessPathRegexDesc": MessageLookupByLibrary.simpleMessage(
      "使用进程路径正则表达式匹配",
    ),
    "ruleActionProcessPathWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "使用进程路径通配符匹配，仅支持*和?通配符",
    ),
    "ruleActionRematchNameDesc": MessageLookupByLibrary.simpleMessage(
      "匹配重匹配名称，多个名称用/分隔",
    ),
    "ruleActionRuleSetDesc": MessageLookupByLibrary.simpleMessage(
      "引用规则集合，需配置rule-providers",
    ),
    "ruleActionSrcGeoipDesc": MessageLookupByLibrary.simpleMessage(
      "匹配来源 IP 所属国家代码",
    ),
    "ruleActionSrcIpAsnDesc": MessageLookupByLibrary.simpleMessage(
      "匹配来源 IP 所属 ASN",
    ),
    "ruleActionSrcIpCidrDesc": MessageLookupByLibrary.simpleMessage(
      "匹配来源 IP 地址范围",
    ),
    "ruleActionSrcIpSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "匹配来源 IP 后缀范围",
    ),
    "ruleActionSrcPortDesc": MessageLookupByLibrary.simpleMessage("匹配请求来源端口范围"),
    "ruleActionSubRuleDesc": MessageLookupByLibrary.simpleMessage(
      "匹配至子规则，需要注意括号的使用",
    ),
    "ruleActionUidDesc": MessageLookupByLibrary.simpleMessage(
      "匹配 Linux USER ID",
    ),
    "rulePresetBittorrentDirect": MessageLookupByLibrary.simpleMessage(
      "BT 下载直连",
    ),
    "rulePresetBlockDot": MessageLookupByLibrary.simpleMessage(
      "屏蔽 DNS over TLS",
    ),
    "rulePresetBlockLoopback": MessageLookupByLibrary.simpleMessage("防止代理回环"),
    "rulePresetBlockQuic": MessageLookupByLibrary.simpleMessage("屏蔽 QUIC"),
    "rulePresetBlockStun": MessageLookupByLibrary.simpleMessage("屏蔽 STUN"),
    "rulePresetLanDirect": MessageLookupByLibrary.simpleMessage("局域网直连"),
    "rulePresetSystemServicesDirect": MessageLookupByLibrary.simpleMessage(
      "Apple 与 Microsoft 直连",
    ),
    "ruleProviders": MessageLookupByLibrary.simpleMessage("规则集"),
    "ruleSetEmptyTip": MessageLookupByLibrary.simpleMessage("规则集中没有可用的条目"),
    "ruleSetInvalidTip": MessageLookupByLibrary.simpleMessage(
      "无法读取该 mrs 文件。请确认文件完整且为 mrs 格式后重试。",
    ),
    "ruleSetMixedTip": MessageLookupByLibrary.simpleMessage(
      "规则集同时包含域名和 IP 段，无法判断类型",
    ),
    "ruleTarget": MessageLookupByLibrary.simpleMessage("规则目标"),
    "rules": MessageLookupByLibrary.simpleMessage("规则"),
    "runTime": MessageLookupByLibrary.simpleMessage("运行时长"),
    "running": MessageLookupByLibrary.simpleMessage("运行中"),
    "runningCore": MessageLookupByLibrary.simpleMessage("运行核心"),
    "runtimeConfig": MessageLookupByLibrary.simpleMessage("运行时配置"),
    "safeMode": MessageLookupByLibrary.simpleMessage("安全模式"),
    "safeModeAppTitle": m70,
    "saturation": MessageLookupByLibrary.simpleMessage("饱和度"),
    "save": MessageLookupByLibrary.simpleMessage("保存"),
    "saveChanges": MessageLookupByLibrary.simpleMessage("是否保存更改？"),
    "search": MessageLookupByLibrary.simpleMessage("搜索"),
    "seconds": MessageLookupByLibrary.simpleMessage("秒"),
    "secondsCount": m71,
    "selectAll": MessageLookupByLibrary.simpleMessage("全选"),
    "selected": MessageLookupByLibrary.simpleMessage("已选择"),
    "server": MessageLookupByLibrary.simpleMessage("服务器"),
    "serviceCheck": MessageLookupByLibrary.simpleMessage("检测"),
    "serviceFailed": MessageLookupByLibrary.simpleMessage("检测失败"),
    "serviceStatus": MessageLookupByLibrary.simpleMessage("服务状态"),
    "settings": MessageLookupByLibrary.simpleMessage("设置"),
    "shareLinkUnreadable": m72,
    "shareLinksInvalid": MessageLookupByLibrary.simpleMessage(
      "无法从链接中读取代理。请确认链接完整且未过期后重试。",
    ),
    "show": MessageLookupByLibrary.simpleMessage("显示"),
    "showLess": MessageLookupByLibrary.simpleMessage("收起"),
    "showMore": MessageLookupByLibrary.simpleMessage("展开"),
    "showNotificationStopAction": MessageLookupByLibrary.simpleMessage(
      "通知栏显示停止按钮",
    ),
    "showPassword": MessageLookupByLibrary.simpleMessage("显示密码"),
    "silentLaunch": MessageLookupByLibrary.simpleMessage("静默启动"),
    "silentLaunchDesc": MessageLookupByLibrary.simpleMessage("静默启动时不显示窗口。"),
    "singBoxBinaryMissing": MessageLookupByLibrary.simpleMessage(
      "未找到 sing-box 二进制",
    ),
    "singBoxDegradationKindChain": MessageLookupByLibrary.simpleMessage("链"),
    "singBoxDegradationKindGroupDropped": MessageLookupByLibrary.simpleMessage(
      "组丢弃",
    ),
    "singBoxDegradationKindGroupMember": MessageLookupByLibrary.simpleMessage(
      "组成员",
    ),
    "singBoxDegradationKindGroupNested": MessageLookupByLibrary.simpleMessage(
      "组嵌套",
    ),
    "singBoxDegradationKindGroupType": MessageLookupByLibrary.simpleMessage(
      "组型",
    ),
    "singBoxDegradationKindNodeProtocol": MessageLookupByLibrary.simpleMessage(
      "节点协议",
    ),
    "singBoxDegradationKindOther": MessageLookupByLibrary.simpleMessage("其他"),
    "singBoxDegradationKindRouting": MessageLookupByLibrary.simpleMessage(
      "分流模板",
    ),
    "singBoxDegradationReasonChain": MessageLookupByLibrary.simpleMessage(
      "链式前置目标在 sing-box 下不可用，未生效。如需此项生效，请改用 mihomo 核心。",
    ),
    "singBoxDegradationReasonChainGroup": MessageLookupByLibrary.simpleMessage(
      "组级 dialer-proxy 在 sing-box 无对应字段。如需此项生效，请改用 mihomo 核心。",
    ),
    "singBoxDegradationReasonGroupCycle": MessageLookupByLibrary.simpleMessage(
      "组成员引用成环，整组未承接。请修正组成员引用后重新导入，或改用 mihomo 核心。",
    ),
    "singBoxDegradationReasonGroupDropped":
        MessageLookupByLibrary.simpleMessage(
          "组内成员全部不可用，整组已跳过。请检查成员节点是否可用后重新导入，或改用 mihomo 核心。",
        ),
    "singBoxDegradationReasonGroupMember": m73,
    "singBoxDegradationReasonGroupMemberReject":
        MessageLookupByLibrary.simpleMessage(
          "REJECT 在 sing-box 无对应出站，已剪除。如需此项生效，请改用 mihomo 核心。",
        ),
    "singBoxDegradationReasonGroupNested": MessageLookupByLibrary.simpleMessage(
      "成员包含其他组，嵌套组未承接。请把嵌套组展开为节点后重新导入，或改用 mihomo 核心。",
    ),
    "singBoxDegradationReasonGroupType": m74,
    "singBoxDegradationReasonNodeProtocol": m75,
    "singBoxDegradationReasonNodeUnusable":
        MessageLookupByLibrary.simpleMessage(
          "缺少 sing-box 所需参数（WireGuard 本地地址）。请补齐 WireGuard 本地地址后重新导入。",
        ),
    "singBoxDegradationReasonRouting": m76,
    "singBoxDegradationRoutingItemName": MessageLookupByLibrary.simpleMessage(
      "订阅分流规则",
    ),
    "singBoxDegradationSourceChain": MessageLookupByLibrary.simpleMessage(
      "链式前置目标在 sing-box 下不可用，未写 detour",
    ),
    "singBoxDegradationSourceChainGroup": MessageLookupByLibrary.simpleMessage(
      "组级 dialer-proxy 在 sing-box 无对应字段",
    ),
    "singBoxDegradationSourceGroupCycle": MessageLookupByLibrary.simpleMessage(
      "组成员引用成环，整组未承接",
    ),
    "singBoxDegradationSourceGroupDropped":
        MessageLookupByLibrary.simpleMessage("组内成员全部不可用"),
    "singBoxDegradationSourceGroupNested": MessageLookupByLibrary.simpleMessage(
      "组成员嵌套超过一层，整组未承接",
    ),
    "singBoxDegradationSourceGroupType": m77,
    "singBoxDegradationSourceMember": m78,
    "singBoxDegradationSourceProtocol": m79,
    "singBoxDegradationSourceReject": MessageLookupByLibrary.simpleMessage(
      "REJECT 成员在 sing-box 1.13+ 无对应出站，已剪除",
    ),
    "singBoxDegradationSourceRouting": m80,
    "singBoxDegradationSourceWireguard": MessageLookupByLibrary.simpleMessage(
      "wireguard 节点缺少本地地址（ip/ipv6）",
    ),
    "singBoxDegradationsAllCarried": MessageLookupByLibrary.simpleMessage(
      "全部承接，sing-box 下无降级",
    ),
    "singBoxDegradationsCount": m81,
    "singBoxDegradationsImportSummary": m82,
    "singBoxDegradationsImportTitle": MessageLookupByLibrary.simpleMessage(
      "导入完成（有 sing-box 降级）",
    ),
    "singBoxDegradationsNative": MessageLookupByLibrary.simpleMessage(
      "sing-box 原生配置：原样使用、不经翻译，因此没有降级清单",
    ),
    "singBoxDegradationsTitle": MessageLookupByLibrary.simpleMessage(
      "sing-box 降级清单",
    ),
    "singBoxDegradationsView": MessageLookupByLibrary.simpleMessage("查看清单"),
    "singBoxDetailEmptyOrUnknownClash": MessageLookupByLibrary.simpleMessage(
      "配置内容为空或不是可识别的 Clash 配置",
    ),
    "singBoxDetailMihomoStopFailed": MessageLookupByLibrary.simpleMessage(
      "mihomo 未能停止，sing-box 未启动，避免双核心同时运行。",
    ),
    "singBoxDetailMihomoStopUnreleased": MessageLookupByLibrary.simpleMessage(
      "mihomo 已应答停止，但运行状态或端口尚未释放，sing-box 未启动。",
    ),
    "singBoxDetailNativeForMihomo": MessageLookupByLibrary.simpleMessage(
      "该配置是 sing-box 原生配置，mihomo 无法使用，请切换到 sing-box 核心",
    ),
    "singBoxDetailNativeNoClashApi": MessageLookupByLibrary.simpleMessage(
      "原生配置未声明 clash_api（experimental.clash_api），Vessel 无法接管其面板",
    ),
    "singBoxDetailNoUsableOutbound": MessageLookupByLibrary.simpleMessage(
      "没有可供 sing-box 使用的代理出站，配置中仅有 direct/block 出站",
    ),
    "singBoxDetailNoUsableOutboundSummary":
        MessageLookupByLibrary.simpleMessage("没有可用的代理出站"),
    "singBoxDetailPanelUnresponsive": MessageLookupByLibrary.simpleMessage(
      "sing-box 已启动，但面板接口未响应",
    ),
    "singBoxDetailStartAlreadyRunning": MessageLookupByLibrary.simpleMessage(
      "sing-box 已在运行。",
    ),
    "singBoxDetailStartChannelTimeout": m83,
    "singBoxDetailStartExitedEarly": m84,
    "singBoxDetailStartSlow": m85,
    "singBoxDetailSwitchPortNotReleased": m86,
    "singBoxDownload": MessageLookupByLibrary.simpleMessage("下载 sing-box"),
    "singBoxDownloadChecksumMismatch": MessageLookupByLibrary.simpleMessage(
      "下载的 sing-box 压缩包校验不符，已删除，请重试。",
    ),
    "singBoxDownloadFailedAllRoutes": m87,
    "singBoxDownloadFailedGeneric": MessageLookupByLibrary.simpleMessage(
      "下载 sing-box 失败，请检查网络后重试。",
    ),
    "singBoxDownloadFailedHttp": m88,
    "singBoxDownloadHint": MessageLookupByLibrary.simpleMessage(
      "sing-box 未随包附带。可下载官方钉版（约 33 MB）到应用数据目录，应用升级不会丢失；也可按 tools/singbox/README.md 手工摆放 sing-box.exe。",
    ),
    "singBoxDownloadNoBinaryInArchive": MessageLookupByLibrary.simpleMessage(
      "下载的 sing-box 压缩包里没有可用的 sing-box.exe。请重新下载；若仍失败，请按下载说明手动摆放 sing-box.exe。",
    ),
    "singBoxDownloadRetry": MessageLookupByLibrary.simpleMessage("重试下载"),
    "singBoxDownloadRouteAppProxy": MessageLookupByLibrary.simpleMessage(
      "核心代理",
    ),
    "singBoxDownloadRouteDirect": MessageLookupByLibrary.simpleMessage("直连"),
    "singBoxDownloadRouteSystemProxy": MessageLookupByLibrary.simpleMessage(
      "系统代理",
    ),
    "singBoxDownloadTimeout": MessageLookupByLibrary.simpleMessage(
      "下载 sing-box 超时，请检查网络后重试。",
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
      "配置不是合法的 JSON，无法按 sing-box 原生配置使用。请修正配置内容后重新导入，或改用 mihomo 核心。",
    ),
    "singBoxNativeMissingOutbounds": MessageLookupByLibrary.simpleMessage(
      "配置缺少 outbounds，无法按 sing-box 原生配置使用。请补齐 outbounds 后重新导入，或改用 mihomo 核心。",
    ),
    "singBoxNativeTopNotObject": MessageLookupByLibrary.simpleMessage(
      "配置顶层不是 JSON 对象，无法按 sing-box 原生配置使用。请把顶层改为 JSON 对象后重新导入，或改用 mihomo 核心。",
    ),
    "singBoxPanelUnavailable": MessageLookupByLibrary.simpleMessage(
      "sing-box 面板不可用",
    ),
    "singBoxPortBusyLeftover": m100,
    "singBoxPortBusyNamedProgram": m101,
    "singBoxPortBusyOwnMihomo": m102,
    "singBoxPortBusyUnknown": m103,
    "singBoxPortBusyUnknownProgram": m104,
    "singBoxStatusCrashNextStep": MessageLookupByLibrary.simpleMessage(
      "请重新连接；若反复出现，请查看日志或改用 mihomo 核心。",
    ),
    "singBoxStatusCrashNoLog": MessageLookupByLibrary.simpleMessage("无日志"),
    "singBoxStatusCrashed": m105,
    "singBoxStatusRunningNativeProxy": m106,
    "singBoxStatusRunningNativeTun": m107,
    "singBoxStatusRunningRenderedProxy": m108,
    "singBoxStatusRunningRenderedTun": m109,
    "singBoxStatusRunningSystemProxy": m110,
    "singBoxStatusRunningTun": MessageLookupByLibrary.simpleMessage(
      "sing-box 运行中（Android TUN）",
    ),
    "singBoxStatusUntranslatedSuffix": m111,
    "singBoxStopUnconfirmed": MessageLookupByLibrary.simpleMessage(
      "sing-box 未确认停止，仍在运行。再点一次断开重试。",
    ),
    "singleAdd": MessageLookupByLibrary.simpleMessage("单条添加"),
    "singleImport": MessageLookupByLibrary.simpleMessage("单条导入"),
    "singleValueTip": m112,
    "skipCertVerify": MessageLookupByLibrary.simpleMessage("跳过证书验证"),
    "skipDomain": MessageLookupByLibrary.simpleMessage("跳过域名"),
    "skipDstAddress": MessageLookupByLibrary.simpleMessage("跳过目标地址"),
    "skipSrcAddress": MessageLookupByLibrary.simpleMessage("跳过来源地址"),
    "sliders": MessageLookupByLibrary.simpleMessage("滑块"),
    "sniffer": MessageLookupByLibrary.simpleMessage("域名嗅探"),
    "sort": MessageLookupByLibrary.simpleMessage("排序"),
    "source": MessageLookupByLibrary.simpleMessage("来源"),
    "specialProxy": MessageLookupByLibrary.simpleMessage("特殊代理"),
    "specialRules": MessageLookupByLibrary.simpleMessage("特殊规则"),
    "speedStatistics": MessageLookupByLibrary.simpleMessage("网速统计"),
    "speedTest": MessageLookupByLibrary.simpleMessage("测速"),
    "speedTestReading": m113,
    "speedTestTrafficNotice": MessageLookupByLibrary.simpleMessage(
      "测速将经该节点下载约 20–100 MB 数据，移动网络下请注意流量。",
    ),
    "speedTestUnavailableUnderSingBox": MessageLookupByLibrary.simpleMessage(
      "sing-box 内核下暂不可测速",
    ),
    "speedTestUnmeasurable": MessageLookupByLibrary.simpleMessage("不可测"),
    "speedTesting": MessageLookupByLibrary.simpleMessage("测速中…"),
    "splitStrategy": MessageLookupByLibrary.simpleMessage("分流策略"),
    "splitStrategyNotEmpty": MessageLookupByLibrary.simpleMessage("分流策略不能为空"),
    "ssidsEmpty": MessageLookupByLibrary.simpleMessage("SSIDs为空"),
    "stackMode": MessageLookupByLibrary.simpleMessage("栈模式"),
    "stackTrace": MessageLookupByLibrary.simpleMessage("堆栈信息"),
    "standard": MessageLookupByLibrary.simpleMessage("标准"),
    "start": MessageLookupByLibrary.simpleMessage("启动"),
    "startVpn": MessageLookupByLibrary.simpleMessage("正在启动VPN…"),
    "startupAndBackground": MessageLookupByLibrary.simpleMessage("启动与后台"),
    "status": MessageLookupByLibrary.simpleMessage("状态"),
    "statusDesc": MessageLookupByLibrary.simpleMessage("关闭 DNS 后将使用系统 DNS。"),
    "stop": MessageLookupByLibrary.simpleMessage("暂停"),
    "stopVpn": MessageLookupByLibrary.simpleMessage("正在停止VPN…"),
    "strategy": MessageLookupByLibrary.simpleMessage("策略"),
    "strictRoute": MessageLookupByLibrary.simpleMessage("严格路由"),
    "strictRouteDesc": MessageLookupByLibrary.simpleMessage(
      "严格路由防止 DNS 等流量绕过虚拟网卡，关闭 IPv6 时会阻断本机的 IPv6 连接。",
    ),
    "style": MessageLookupByLibrary.simpleMessage("风格"),
    "submit": MessageLookupByLibrary.simpleMessage("提交"),
    "subscriptionInfo": MessageLookupByLibrary.simpleMessage("订阅信息"),
    "subscriptions": MessageLookupByLibrary.simpleMessage("订阅"),
    "sudoPasswordTitle": MessageLookupByLibrary.simpleMessage("输入 sudo 密码"),
    "suspended": MessageLookupByLibrary.simpleMessage("挂起中…"),
    "sync": MessageLookupByLibrary.simpleMessage("同步"),
    "system": MessageLookupByLibrary.simpleMessage("系统"),
    "systemApp": MessageLookupByLibrary.simpleMessage("系统应用"),
    "systemProxy": MessageLookupByLibrary.simpleMessage("系统代理"),
    "tapToAuthorize": MessageLookupByLibrary.simpleMessage("点击授权"),
    "target": MessageLookupByLibrary.simpleMessage("目标"),
    "tcpConcurrent": MessageLookupByLibrary.simpleMessage("TCP并发"),
    "testUrl": MessageLookupByLibrary.simpleMessage("测速链接"),
    "testUrlApplyNote": MessageLookupByLibrary.simpleMessage(
      "此处变更将在下次应用配置或应用启动时到达内核。",
    ),
    "textScale": MessageLookupByLibrary.simpleMessage("文本缩放"),
    "textScalePreview": MessageLookupByLibrary.simpleMessage("应用内的文字将以这个大小显示"),
    "theme": MessageLookupByLibrary.simpleMessage("主题"),
    "themeMode": MessageLookupByLibrary.simpleMessage("主题模式"),
    "tight": MessageLookupByLibrary.simpleMessage("紧凑"),
    "time": MessageLookupByLibrary.simpleMessage("时间"),
    "timeout": MessageLookupByLibrary.simpleMessage("超时"),
    "tip": MessageLookupByLibrary.simpleMessage("提示"),
    "toggle": MessageLookupByLibrary.simpleMessage("切换"),
    "tolerance": MessageLookupByLibrary.simpleMessage("容差"),
    "tools": MessageLookupByLibrary.simpleMessage("工具"),
    "torch": MessageLookupByLibrary.simpleMessage("手电筒"),
    "total": MessageLookupByLibrary.simpleMessage("总计"),
    "totalTraffic": MessageLookupByLibrary.simpleMessage("总流量"),
    "traffic": MessageLookupByLibrary.simpleMessage("流量"),
    "trafficUsage": MessageLookupByLibrary.simpleMessage("流量统计"),
    "transport": MessageLookupByLibrary.simpleMessage("传输协议"),
    "tun": MessageLookupByLibrary.simpleMessage("虚拟网卡"),
    "tunAuthorizationFailed": MessageLookupByLibrary.simpleMessage(
      "虚拟网卡授权失败，已关闭。请以管理员身份重新打开应用后，再开启虚拟网卡。",
    ),
    "tunDesc": MessageLookupByLibrary.simpleMessage("虚拟网卡仅在管理员模式生效。"),
    "tunOverrideDesc": MessageLookupByLibrary.simpleMessage(
      "添加的项会覆写所有配置的虚拟网卡设置，未添加的项沿用配置自身的设置。自定义配置自己添加的项优先。",
    ),
    "turnOff": MessageLookupByLibrary.simpleMessage("关闭"),
    "turnOn": MessageLookupByLibrary.simpleMessage("开启"),
    "udpRelayMode": MessageLookupByLibrary.simpleMessage("UDP 中继模式"),
    "udpTimeout": MessageLookupByLibrary.simpleMessage("UDP 超时"),
    "udpTimeoutDesc": MessageLookupByLibrary.simpleMessage(
      "UDP 超时以秒为单位，仅在 gvisor、system 和 mixed 栈生效。",
    ),
    "unavailableUnderSingBox": MessageLookupByLibrary.simpleMessage(
      "sing-box 下不可用",
    ),
    "undo": MessageLookupByLibrary.simpleMessage("撤销"),
    "unifiedDelay": MessageLookupByLibrary.simpleMessage("统一延迟"),
    "universalImportAndroidNote": MessageLookupByLibrary.simpleMessage(
      "Android 由 sing-box VPN 运行时接管。",
    ),
    "universalImportConfirm": MessageLookupByLibrary.simpleMessage("确认导入"),
    "universalImportConfirmHint": MessageLookupByLibrary.simpleMessage(
      "解析成功后可在此确认导入",
    ),
    "universalImportDefaultLabel": MessageLookupByLibrary.simpleMessage(
      "Vessel 导入",
    ),
    "universalImportDetected": m114,
    "universalImportDownloadFailed": m115,
    "universalImportDownloadParse": MessageLookupByLibrary.simpleMessage(
      "下载并解析",
    ),
    "universalImportExportCancelled": MessageLookupByLibrary.simpleMessage(
      "已取消导出。",
    ),
    "universalImportExportFailed": m116,
    "universalImportExportSaved": m117,
    "universalImportExportSingBox": MessageLookupByLibrary.simpleMessage(
      "导出 sing-box 配置",
    ),
    "universalImportFailed": m118,
    "universalImportFileReadFailed": m119,
    "universalImportFromFile": MessageLookupByLibrary.simpleMessage("从文件导入"),
    "universalImportFromFileDesc": MessageLookupByLibrary.simpleMessage(
      "Clash YAML / sing-box JSON / 链接文本",
    ),
    "universalImportFromPaste": MessageLookupByLibrary.simpleMessage("解析粘贴的文本"),
    "universalImportFromPasteDesc": MessageLookupByLibrary.simpleMessage(
      "粘贴内容后点「解析文本」",
    ),
    "universalImportFromUrl": MessageLookupByLibrary.simpleMessage("从订阅链接导入"),
    "universalImportFromUrlDesc": MessageLookupByLibrary.simpleMessage(
      "支持 Clash / sing-box / 分享链接",
    ),
    "universalImportListSeparator": MessageLookupByLibrary.simpleMessage("、"),
    "universalImportNameLabel": MessageLookupByLibrary.simpleMessage("配置名称"),
    "universalImportNativeNote": MessageLookupByLibrary.simpleMessage(
      "；原生配置将原样保存，不做转换，路由模板不适用",
    ),
    "universalImportNoNodes": MessageLookupByLibrary.simpleMessage(
      "未解析出任何节点，请检查内容格式。",
    ),
    "universalImportNoNodesToImport": MessageLookupByLibrary.simpleMessage(
      "没有可导入的节点。",
    ),
    "universalImportParseFailed": m120,
    "universalImportParseText": MessageLookupByLibrary.simpleMessage("解析文本"),
    "universalImportPasteHint": MessageLookupByLibrary.simpleMessage("粘贴配置文本…"),
    "universalImportPickFile": MessageLookupByLibrary.simpleMessage("选择文件"),
    "universalImportPreviewTitle": MessageLookupByLibrary.simpleMessage("解析结果"),
    "universalImportSkippedSuffix": m121,
    "universalImportSubtitle": MessageLookupByLibrary.simpleMessage(
      "Clash / sing-box / 分享链接 / 订阅，一次导入",
    ),
    "universalImportTemplateLabel": MessageLookupByLibrary.simpleMessage(
      "路由模板",
    ),
    "universalImportTitle": MessageLookupByLibrary.simpleMessage("万能导入"),
    "universalImportUnsupportedSuffix": m122,
    "universalImportUntranslatedSuffix": m123,
    "universalImportUrlEmpty": MessageLookupByLibrary.simpleMessage(
      "请先填写订阅链接。",
    ),
    "unknown": MessageLookupByLibrary.simpleMessage("未知"),
    "unknownNetworkError": MessageLookupByLibrary.simpleMessage(
      "未知网络错误。请检查网络连接后重试；若仍失败，请查看日志。",
    ),
    "unmaximize": MessageLookupByLibrary.simpleMessage("向下还原"),
    "unnamed": MessageLookupByLibrary.simpleMessage("未命名"),
    "unpinWindow": MessageLookupByLibrary.simpleMessage("取消置顶"),
    "update": MessageLookupByLibrary.simpleMessage("更新"),
    "upload": MessageLookupByLibrary.simpleMessage("上传"),
    "url": MessageLookupByLibrary.simpleMessage("URL"),
    "urlTip": m124,
    "useHosts": MessageLookupByLibrary.simpleMessage("使用Hosts"),
    "useSystemHosts": MessageLookupByLibrary.simpleMessage("使用系统Hosts"),
    "usedTraffic": MessageLookupByLibrary.simpleMessage("已用流量"),
    "username": MessageLookupByLibrary.simpleMessage("用户名"),
    "value": MessageLookupByLibrary.simpleMessage("值"),
    "view": MessageLookupByLibrary.simpleMessage("查看"),
    "vpnConfigChangeDetected": MessageLookupByLibrary.simpleMessage(
      "检测到VPN相关配置改动",
    ),
    "vpnEnableDesc": MessageLookupByLibrary.simpleMessage(
      "VPN 通过 VpnService 自动路由系统所有流量。",
    ),
    "vpnIpv6": MessageLookupByLibrary.simpleMessage("VPN IPv6"),
    "whitelistMode": MessageLookupByLibrary.simpleMessage("白名单模式"),
    "writeToSystem": MessageLookupByLibrary.simpleMessage("写入系统"),
    "yearsAgo": m125,
    "yearsAgoShort": m126,
    "zhCN": MessageLookupByLibrary.simpleMessage("中文简体"),
  };
}
