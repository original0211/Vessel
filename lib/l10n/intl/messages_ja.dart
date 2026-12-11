// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ja locale. All the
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
  String get localeName => 'ja';

  static String m0(count, skipped) => "${count}件を追加、${skipped}件は既存のためスキップ";

  static String m1(path) => "バイナリ：${path}";

  static String m2(detail) => "データを消去できませんでした：${detail}";

  static String m3(code) =>
      "Windows が VesselCore.exe の実行を拒否しました（エラー ${code}）。スマート アプリ コントロールや AppLocker などのアプリ制御ポリシーは未署名のプログラムをブロックします。ポリシーで Vessel を許可するか、ポリシーを無効にしてから再試行してください。";

  static String m4(core) => "${core} は停止中";

  static String m5(restored) =>
      "現在のプロファイルを適用できなかったため、${restored} を再び実行しています。しばらくしてから再試行してください。";

  static String m6(detail) => "元のメッセージ：${detail}";

  static String m7(core) =>
      "現在のプロファイルは ${core} 用に変換できないため、切り替えを中止しました。プロファイルを調整してから再試行してください。";

  static String m8(core) => "${core} の起動に失敗しました。ログを確認してから再試行してください。";

  static String m9(core, restored) =>
      "${core} の起動に失敗したため、${restored} を再び実行しています。しばらくしてから再試行してください。";

  static String m10(core) => "${core} を起動しています…";

  static String m11(name) =>
      "アプリの起動が2回連続で完了しませんでした。クラッシュループを断ち切るため、プロファイル ${name} の選択を解除し、今回の自動セットアップをスキップしました。いつでも選択し直せます。";

  static String m12(url) => "${url} からプロファイルを作成しますか？";

  static String m13(message) => "コアがこのプロキシを解析できません：${message}";

  static String m14(proxy, target) =>
      "${proxy} は ${target} 経由で接続しますが、${target} から再び ${proxy} に戻るため、ループになります";

  static String m15(name) => "名前 ${name} は他のプロキシまたはプロキシグループで使用されています";

  static String m16(path) => "プロキシグループが循環参照しています：${path}";

  static String m17(name) =>
      "空グループのフォールバックはプロキシである必要がありますが、${name} は存在しないかプロキシグループです";

  static String m18(name, message) => "${name}は有効な正規表現ではありません：${message}";

  static String m19(name) => "ダイヤラープロキシ ${name} が存在しません";

  static String m20(names) => "次のプロキシプロバイダーは存在しません：${names}";

  static String m21(names) => "次のプロキシまたはポリシーは存在しません：${names}";

  static String m22(name) => "${name} は組み込みポリシー名のため使用できません";

  static String m23(count) => "${count} 日前";

  static String m24(count) => "${count} 日前";

  static String m25(count) => " · 失敗${count}";

  static String m26(count) => "直近${count}回";

  static String m27(label) => "選択した${label}を削除してもよろしいですか？";

  static String m28(count) => "除外 SSID を ${count} 件削除しますか？";

  static String m29(label) => "この${label}を削除してもよろしいですか？";

  static String m30(label) => "${label}の詳細";

  static String m31(name) => "${name} 経由の接続が使用元のプロキシに戻るため、接続を中止しました";

  static String m32(base, route) => "${base}（${route} 経由）";

  static String m33(label) => "${label}は空にできません";

  static String m34(label) =>
      "${label}はすでに存在します。別の名前を使うか、既存の項目を削除してから再試行してください。";

  static String m35(count) => "${count} 件が失敗しました";

  static String m36(label, message) => "${label}：${message}";

  static String m37(name) => "${name} はすでに最新です";

  static String m38(name) => "${name} を更新しました";

  static String m39(count) => "${count} 時間前";

  static String m40(count) => "${count} 時間前";

  static String m41(target) => "${target} は無効なポリシーです";

  static String m42(ruleSet) => "${ruleSet} は無効なルールセットです";

  static String m43(subRule) => "${subRule} は無効な SUB_RULE です";

  static String m44(count) => "${count} 件";

  static String m45(line, message) => "${line}行目：${message}";

  static String m46(appName) =>
      "1. システム設定 > プライバシーとセキュリティ を開く\n2. 位置情報サービス を選択\n3. リストで ${appName} を見つけてチェックを入れる\n\n設定が完了したらアプリに戻ると、通常どおり使用できます。ご協力ありがとうございます。";

  static String m47(count) =>
      "デフォルトで記録します。最新 ${count} 件をメモリに保持し、アプリ再起動で消去されます。一覧とエクスポートでは認証情報がマスクされます。";

  static String m48(label, max) => "${label}は最大${max}文字です";

  static String m49(count) => "${count} 分前";

  static String m50(count) => "${count} 分前";

  static String m51(count) => "${count} か月前";

  static String m52(count) => "${count} か月前";

  static String m53(code) =>
      "サーバーがアクセスを拒否しました（HTTP ${code}）。リンクの期限切れか、認証情報が誤っている可能性があります";

  static String m54(code) =>
      "サーバーがリクエストを拒否しました（HTTP ${code}）。リンクと認証情報が正しいか確認してから再試行してください。";

  static String m55(code) =>
      "このアドレスには何も見つかりませんでした（HTTP ${code}）。URL が正しいか確認してください";

  static String m56(detail) => "ネットワークリクエストに失敗しました：${detail}";

  static String m57(code) => "サーバーで問題が発生しました（HTTP ${code}）。しばらくしてから再試行してください";

  static String m58(label) => "${label}はまだありません";

  static String m59(label, min, max) => "${label}は${min}から${max}の範囲で指定してください";

  static String m60(label) => "${label}は数値である必要があります";

  static String m61(label) => "「${label}」を削除しました";

  static String m62(label, nodes, rules) =>
      "「${label}」をインポートしました：ノード ${nodes} 件、ルール ${rules} 件。";

  static String m63(label) => "「${label}」をインポートしました（ノード数とルール数は不明）。";

  static String m64(count) => "${count} 件のプロファイルをインポートしました。";

  static String m65(name, count) => "${name} など${count}件のプロキシ";

  static String m66(count) => "${count} 件のキャッシュファイルを削除しました。";

  static String m67(count) =>
      "${count} 件のカスタムプロファイルを通常のプロファイルに変換しました（効果はプロファイルファイルに固定されています）";

  static String m68(path) => "復元前のスナップショットを ${path} に保存しました。";

  static String m69(names) => "変換できませんでした：${names}。変更せず保持され、適用されていません。";

  static String m70(appName) => "${appName}（セーフモード）";

  static String m71(count) => "${count} 秒";

  static String m72(link) => "${link} からプロキシを読み取れませんでした";

  static String m73(member) =>
      "メンバー ${member} は sing-box で利用できないため除外されました。これを有効にするには、mihomo コアに切り替えてください。";

  static String m74(type) =>
      "グループ種別 ${type} は引き継がれません。select と url-test のみです。グループ種別を select か url-test に変えて再インポートするか、mihomo コアに切り替えてください。";

  static String m75(type) =>
      "プロトコル ${type} は sing-box でサポートされていません。これを有効にするには、mihomo コアに切り替えてください。";

  static String m76(count) =>
      "サブスクリプションのルール ${count} 件は引き継がれず、組み込みテンプレートが適用されます。サブスクリプションのルールを有効にするには、mihomo コアに切り替えるか、ルーティングテンプレートを調整してください。";

  static String m77(type) => "组类型 ${type} 未承接（契约只保留 select / url-test）";

  static String m78(member) => "成员 ${member} 在 sing-box 下不可用，已剪除";

  static String m79(type) => "协议 ${type} 不在 sing-box 渲染契约内";

  static String m80(count) => "共 ${count} 条订阅规则未移植，由内置模板替代";

  static String m81(count) => "sing-box 降格 ${count} 件";

  static String m82(count) =>
      "このプロファイルには sing-box で降格される項目が ${count} 件あります。一覧で各項目を確認できます。";

  static String m83(seconds) =>
      "sing-box のプロセスは動作していますが、パネルチャネルが ${seconds} 秒以内に応答しなかったため、今回の起動を停止しました。再試行してください。繰り返す場合はログを確認するか、mihomo コアに切り替えてください。";

  static String m84(code) => "sing-box は起動直後に終了しました（終了コード ${code}）。";

  static String m85(seconds) =>
      "sing-box の起動が遅く、${seconds} 秒経っても準備できていません。もう少しお待ちください。応答がないままの場合はログを確認してください。";

  static String m86(port) => "前のコアがポート ${port} を解放していないため、切り替えを中止しました。";

  static String m87(routes) =>
      "sing-box のダウンロードに失敗しました：${routes} を順に試しましたが、すべて失敗しました。ネットワークを確認して再試行してください。";

  static String m88(statusCode) =>
      "sing-box のダウンロードに失敗しました：サーバーが ${statusCode} を返しました。しばらくしてから再試行してください。失敗が続く場合はネットワークを確認して再度ダウンロードしてください。";

  static String m89(arch) =>
      "対応していない Windows アーキテクチャ：${arch}。このマシンに合ったビルドを使うか、mihomo コアをそのまま使ってください。";

  static String m90(percent) => "sing-box をダウンロード中… ${percent}%";

  static String m91(count) => "対応しないグループタイプ ×${count}";

  static String m92(count) => "使用可能なメンバーのないグループ ×${count}";

  static String m93(count) => "使用できないノード ×${count}";

  static String m94(count) => "その他の未変換項目 ×${count}";

  static String m95(entries) => "sing-box が対応しないノードプロトコル：${entries}";

  static String m96(count) => "スキップされた REJECT メンバー ×${count}";

  static String m97(count) => "変換されなかったルール ×${count}";

  static String m98(version, path) => "アプリ管理のバイナリ（バージョン ${version}）：${path}";

  static String m99(code) => "不明な sing-box メッセージ（${code}）";

  static String m100(port, pid) =>
      "ポート ${port} は前回の実行で残った sing-box（PID ${pid}）に使用されています。sing-box は起動しませんでした";

  static String m101(port, name, pid) =>
      "ポート ${port} は ${name}（PID ${pid}）に使用されています。sing-box は起動しませんでした";

  static String m102(port, pid) =>
      "ポート ${port} はこのアプリの mihomo コアプロセス（PID ${pid}）に使用されています。sing-box は起動しませんでした";

  static String m103(port) =>
      "ポート ${port} は他のプログラムに使用されています（所有者を判定できません）。sing-box は起動しませんでした";

  static String m104(port, pid) =>
      "ポート ${port} は不明なプログラム（PID ${pid}）に使用されています。sing-box は起動しませんでした";

  static String m105(code) => "sing-box が予期せず終了しました（終了コード ${code}）";

  static String m106(port) =>
      "sing-box 実行中、システムプロキシ 127.0.0.1:${port}（ネイティブ設定をそのまま使用）";

  static String m107(port) =>
      "sing-box 実行中（Android TUN、ネイティブ設定をそのまま使用、パネル 127.0.0.1:${port}）";

  static String m108(port) => "sing-box 実行中、システムプロキシ 127.0.0.1:${port}";

  static String m109(port) => "sing-box 実行中（Android TUN、パネル 127.0.0.1:${port}）";

  static String m110(port) => "sing-box 実行中、システムプロキシ 127.0.0.1:${port}";

  static String m111(count) =>
      "（${count} 件のルールまたはノードが変換されませんでした。エクスポートの説明をご覧ください）";

  static String m112(label) => "${label}は1項目のみ指定できます";

  static String m113(mbps) => "↓ ${mbps} Mbps · 単一接続";

  static String m114(format, count) => "検出：${format}、${count} 個のノード";

  static String m115(error) =>
      "サブスクリプションのダウンロードに失敗しました：${error}。リンクとネットワークを確認してから再試行してください。";

  static String m116(error) =>
      "エクスポートに失敗しました：${error}。保存先に書き込めるか確認してから再試行してください。";

  static String m117(uri) => "sing-box 設定を ${uri} に保存しました";

  static String m118(error) =>
      "インポートに失敗しました：${error}。設定を確認して再試行してください。それでも失敗する場合はログを確認してください。";

  static String m119(error) =>
      "ファイルを読み取れませんでした：${error}。ファイルが移動・使用中でないか確認し、再度選択してください。";

  static String m120(error) =>
      "解析できませんでした：${error}。内容が完全で形式が正しいか確認してから再試行してください。";

  static String m121(items) => "、スキップ：${items}";

  static String m122(items) => "、未対応：${items}";

  static String m123(items) => "、未変換：${items}";

  static String m124(label) => "${label}はURLである必要があります";

  static String m125(count) => "${count} 年前";

  static String m126(count) => "${count} 年前";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "about": MessageLookupByLibrary.simpleMessage("アプリについて"),
    "accessControl": MessageLookupByLibrary.simpleMessage("アクセス制御"),
    "accessControlAllowDesc": MessageLookupByLibrary.simpleMessage(
      "選択したアプリのみVPNを経由します",
    ),
    "accessControlDisabledDesc": MessageLookupByLibrary.simpleMessage(
      "アプリアクセス制御は無効です",
    ),
    "accessControlNotAllowDesc": MessageLookupByLibrary.simpleMessage(
      "選択したアプリはVPNから除外されます",
    ),
    "accessControlSettings": MessageLookupByLibrary.simpleMessage("アクセス制御の設定"),
    "accessListOnlyNote": MessageLookupByLibrary.simpleMessage(
      "このページのアプリ一覧の表示にのみ影響します。",
    ),
    "account": MessageLookupByLibrary.simpleMessage("アカウント"),
    "action": MessageLookupByLibrary.simpleMessage("アクション"),
    "actionDelayTest": MessageLookupByLibrary.simpleMessage("すべての遅延をテスト"),
    "actionDelayTesting": MessageLookupByLibrary.simpleMessage("遅延をテスト中…"),
    "actionDirectMode": MessageLookupByLibrary.simpleMessage("ダイレクトモード"),
    "actionGlobalMode": MessageLookupByLibrary.simpleMessage("グローバルモード"),
    "actionMode": MessageLookupByLibrary.simpleMessage("モード切替"),
    "actionProxy": MessageLookupByLibrary.simpleMessage("システムプロキシ"),
    "actionRuleMode": MessageLookupByLibrary.simpleMessage("ルールモード"),
    "actionStart": MessageLookupByLibrary.simpleMessage("開始/停止"),
    "actionTun": MessageLookupByLibrary.simpleMessage("TUN"),
    "actionUpdateProfiles": MessageLookupByLibrary.simpleMessage("プロファイルを更新"),
    "actionView": MessageLookupByLibrary.simpleMessage("表示/非表示"),
    "add": MessageLookupByLibrary.simpleMessage("追加"),
    "addOverrideEntry": MessageLookupByLibrary.simpleMessage("上書き項目を追加"),
    "addProfile": MessageLookupByLibrary.simpleMessage("プロファイルを追加"),
    "addRule": MessageLookupByLibrary.simpleMessage("ルールを追加"),
    "addSsid": MessageLookupByLibrary.simpleMessage("SSIDを追加"),
    "additionalParameters": MessageLookupByLibrary.simpleMessage("追加パラメータ"),
    "additionalPrefix": MessageLookupByLibrary.simpleMessage("名前のプレフィックス"),
    "additionalSuffix": MessageLookupByLibrary.simpleMessage("名前のサフィックス"),
    "address": MessageLookupByLibrary.simpleMessage("アドレス"),
    "advanced": MessageLookupByLibrary.simpleMessage("詳細設定"),
    "ageEncryptedProfile": MessageLookupByLibrary.simpleMessage("暗号化されたプロファイル"),
    "ageSecretKey": MessageLookupByLibrary.simpleMessage("age 秘密鍵"),
    "ageSecretKeyRequiredTip": MessageLookupByLibrary.simpleMessage(
      "このプロファイルは age で暗号化されており、復号には age 秘密鍵が必要です",
    ),
    "agree": MessageLookupByLibrary.simpleMessage("同意する"),
    "allowBypass": MessageLookupByLibrary.simpleMessage("アプリによるVPNバイパスを許可"),
    "allowLan": MessageLookupByLibrary.simpleMessage("LANプロキシ"),
    "allowedIps": MessageLookupByLibrary.simpleMessage("許可する IP"),
    "androidSingBoxRuntimeStatus": MessageLookupByLibrary.simpleMessage(
      "Android sing-box VPN ランタイム",
    ),
    "answers": MessageLookupByLibrary.simpleMessage("応答"),
    "app": MessageLookupByLibrary.simpleMessage("アプリ"),
    "appAccessControl": MessageLookupByLibrary.simpleMessage("アプリアクセス制御"),
    "appendSystemDns": MessageLookupByLibrary.simpleMessage("システムDNSを追加"),
    "authorize": MessageLookupByLibrary.simpleMessage("許可"),
    "authorized": MessageLookupByLibrary.simpleMessage("許可済み"),
    "auto": MessageLookupByLibrary.simpleMessage("自動"),
    "autoCheckUpdate": MessageLookupByLibrary.simpleMessage("更新の自動チェック"),
    "autoCloseConnections": MessageLookupByLibrary.simpleMessage("接続を自動的に閉じる"),
    "autoCloseConnectionsDesc": MessageLookupByLibrary.simpleMessage(
      "プロキシを切り替えると、既存の接続を自動的に閉じます。",
    ),
    "autoLaunch": MessageLookupByLibrary.simpleMessage("自動起動"),
    "autoRun": MessageLookupByLibrary.simpleMessage("自動実行"),
    "autoRunDesc": MessageLookupByLibrary.simpleMessage(
      "自動実行はアプリを開いたときにプロキシを開始します。",
    ),
    "autoUpdate": MessageLookupByLibrary.simpleMessage("自動更新"),
    "autoUpdateInterval": MessageLookupByLibrary.simpleMessage("自動更新間隔"),
    "back": MessageLookupByLibrary.simpleMessage("戻る"),
    "backup": MessageLookupByLibrary.simpleMessage("バックアップ"),
    "backupAndRestore": MessageLookupByLibrary.simpleMessage("バックアップと復元"),
    "backupFromNewerVersion": MessageLookupByLibrary.simpleMessage(
      "このバックアップは新しいバージョンのアプリで作成されています。アプリを更新してから復元してください",
    ),
    "backupSuccess": MessageLookupByLibrary.simpleMessage("バックアップが完了しました"),
    "basicInfo": MessageLookupByLibrary.simpleMessage("基本情報"),
    "batchAdd": MessageLookupByLibrary.simpleMessage("一括追加"),
    "batchImport": MessageLookupByLibrary.simpleMessage("一括インポート"),
    "batchLinkInputTip": MessageLookupByLibrary.simpleMessage(
      "1行に1つのリンクを入力してください",
    ),
    "batchListInputTip": MessageLookupByLibrary.simpleMessage(
      "1行に1項目、またはカンマ区切りで入力してください",
    ),
    "batchMapInputTip": MessageLookupByLibrary.simpleMessage(
      "1行に1件、キーと値はスペースで区切ってください",
    ),
    "batchPreviewTip": m0,
    "batchUrlInputTip": MessageLookupByLibrary.simpleMessage(
      "1行に1つのURLを入力してください",
    ),
    "batteryOptimizationDesc": MessageLookupByLibrary.simpleMessage(
      "電池の最適化を無視すると、アプリがバックグラウンドで動作し続けます。",
    ),
    "binaryPathLabel": m1,
    "blacklistMode": MessageLookupByLibrary.simpleMessage("ブラックリストモード"),
    "brightness": MessageLookupByLibrary.simpleMessage("明度"),
    "bypassDomain": MessageLookupByLibrary.simpleMessage("除外ドメイン"),
    "bypassDomainDesc": MessageLookupByLibrary.simpleMessage(
      "除外ドメインはシステムプロキシが有効な場合のみ適用されます。",
    ),
    "bypassPrivateRoute": MessageLookupByLibrary.simpleMessage(
      "プライベートアドレスをバイパス",
    ),
    "bypassPrivateRouteDesc": MessageLookupByLibrary.simpleMessage(
      "プライベートアドレスをバイパスすると、LAN・ループバック・マルチキャストのアドレスは TUN を通りません。",
    ),
    "cache": MessageLookupByLibrary.simpleMessage("キャッシュ"),
    "cacheAlgorithm": MessageLookupByLibrary.simpleMessage("キャッシュアルゴリズム"),
    "cacheCorrupt": MessageLookupByLibrary.simpleMessage(
      "キャッシュが破損しています。クリアしますか？",
    ),
    "cacheMaxSize": MessageLookupByLibrary.simpleMessage("キャッシュサイズ"),
    "cameraPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "QRコードをスキャンするには、システム設定でカメラへのアクセスを許可するか、アルバムからQRコード画像を選択してください。",
    ),
    "cameraPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "カメラの権限が必要です",
    ),
    "cameraUnavailable": MessageLookupByLibrary.simpleMessage("カメラを使用できません"),
    "cancel": MessageLookupByLibrary.simpleMessage("キャンセル"),
    "cancelSelectAll": MessageLookupByLibrary.simpleMessage("すべて選択解除"),
    "changeModeFailedTip": MessageLookupByLibrary.simpleMessage(
      "モードの切り替えに失敗しました。元のモードのままです。コアが実行中か確認して再試行してください。",
    ),
    "changeProxyFailedTip": MessageLookupByLibrary.simpleMessage(
      "プロキシの切り替えに失敗したため、前回の選択に戻しました。コアが実行中か確認してから再試行してください。",
    ),
    "changelogBreaking": MessageLookupByLibrary.simpleMessage("破壊的変更"),
    "changelogFeatures": MessageLookupByLibrary.simpleMessage("新機能"),
    "changelogFixes": MessageLookupByLibrary.simpleMessage("不具合修正"),
    "changelogPerformance": MessageLookupByLibrary.simpleMessage("パフォーマンス"),
    "changelogReverts": MessageLookupByLibrary.simpleMessage("取り消し"),
    "checkCertificate": MessageLookupByLibrary.simpleMessage("TLS証明書を検証"),
    "checkCertificateDesc": MessageLookupByLibrary.simpleMessage(
      "TLS 証明書の検証を無効にすると、サブスクリプションとバックアップが中間者攻撃にさらされます。",
    ),
    "checkUpdate": MessageLookupByLibrary.simpleMessage("更新を確認"),
    "checkUpdateError": MessageLookupByLibrary.simpleMessage("すでに最新バージョンです"),
    "checkUpdateFailedTip": MessageLookupByLibrary.simpleMessage(
      "GitHub に接続できず、更新を確認できませんでした。接続を確認して再試行してください。",
    ),
    "cipher": MessageLookupByLibrary.simpleMessage("暗号方式"),
    "clearData": MessageLookupByLibrary.simpleMessage("データを消去"),
    "clearDataAndExitTip": MessageLookupByLibrary.simpleMessage(
      "すべてのプロファイル、設定、ローカルデータを削除してアプリを終了します。もう一度開くと最初から始められます。",
    ),
    "clearDataFailed": m2,
    "clearSearch": MessageLookupByLibrary.simpleMessage("検索をクリア"),
    "clientFingerprint": MessageLookupByLibrary.simpleMessage(
      "クライアントフィンガープリント",
    ),
    "clipboardExport": MessageLookupByLibrary.simpleMessage("クリップボードへエクスポート"),
    "clipboardImport": MessageLookupByLibrary.simpleMessage("クリップボードからインポート"),
    "clipboardWriteFailed": MessageLookupByLibrary.simpleMessage(
      "クリップボードにコピーできませんでした。選択範囲が大きすぎる可能性があります。選択範囲を小さくして再試行してください。",
    ),
    "close": MessageLookupByLibrary.simpleMessage("閉じる"),
    "closeConnections": MessageLookupByLibrary.simpleMessage("接続を閉じる"),
    "color": MessageLookupByLibrary.simpleMessage("カラー"),
    "columns": MessageLookupByLibrary.simpleMessage("列数"),
    "compact": MessageLookupByLibrary.simpleMessage("コンパクト"),
    "confirm": MessageLookupByLibrary.simpleMessage("OK"),
    "confirmClearAllData": MessageLookupByLibrary.simpleMessage(
      "すべてのデータを消去しますか？すべてのプロファイル、設定、ローカルデータが削除され、アプリが終了します。元に戻せません。",
    ),
    "confirmExitWindow": MessageLookupByLibrary.simpleMessage(
      "現在のウィンドウを閉じてもよろしいですか？",
    ),
    "congestionController": MessageLookupByLibrary.simpleMessage("TCP 輻輳制御"),
    "congestionControllerDesc": MessageLookupByLibrary.simpleMessage(
      "TCP 輻輳制御は mips スタックでのみ有効です。",
    ),
    "connected": MessageLookupByLibrary.simpleMessage("接続済み"),
    "connecting": MessageLookupByLibrary.simpleMessage("接続中…"),
    "connection": MessageLookupByLibrary.simpleMessage("接続"),
    "connectionFailed": MessageLookupByLibrary.simpleMessage("接続に失敗しました"),
    "connectionStats": MessageLookupByLibrary.simpleMessage("接続統計"),
    "connections": MessageLookupByLibrary.simpleMessage("接続"),
    "content": MessageLookupByLibrary.simpleMessage("内容"),
    "copy": MessageLookupByLibrary.simpleMessage("コピー"),
    "copyEnvVar": MessageLookupByLibrary.simpleMessage("環境変数をコピー"),
    "copyLink": MessageLookupByLibrary.simpleMessage("リンクをコピー"),
    "copySuccess": MessageLookupByLibrary.simpleMessage("コピーしました"),
    "core": MessageLookupByLibrary.simpleMessage("コア"),
    "coreBlockedByPolicyTip": m3,
    "coreBlockedBySmartAppControlTip": MessageLookupByLibrary.simpleMessage(
      "Windows のスマート アプリ コントロールが、署名されていない VesselCore.exe をブロックしました。Windows セキュリティ → アプリとブラウザーの制御 → スマート アプリ コントロールの設定で「オフ」を選び、Vessel を再起動してください。一度オフにすると、Windows を再インストールしない限り再度オンにはできません。",
    ),
    "coreIpv6": MessageLookupByLibrary.simpleMessage("コア IPv6"),
    "coreNotConnectedTip": MessageLookupByLibrary.simpleMessage(
      "コアに接続されていません。コアを起動してからもう一度お試しください",
    ),
    "coreNotRunning": m4,
    "coreStatus": MessageLookupByLibrary.simpleMessage("コアの状態"),
    "coreSwitchAdminRequired": MessageLookupByLibrary.simpleMessage(
      "TUN が有効なため、管理者権限が必要です。管理者としてアプリを実行してから、もう一度切り替えてください。",
    ),
    "coreSwitchApplyFailed": MessageLookupByLibrary.simpleMessage(
      "コアは起動しましたが、現在のプロファイルを適用できませんでした。しばらくしてから再試行してください。",
    ),
    "coreSwitchApplyFailedRestored": m5,
    "coreSwitchApplying": MessageLookupByLibrary.simpleMessage(
      "現在のプロファイルを適用しています…",
    ),
    "coreSwitchBinaryUnavailable": MessageLookupByLibrary.simpleMessage(
      "sing-box バイナリをダウンロードできなかったため、切り替えを中止しました。ネットワークを確認して再試行するか、説明に従って sing-box.exe を手動で配置してください。",
    ),
    "coreSwitchChannelUnavailable": MessageLookupByLibrary.simpleMessage(
      "sing-box サービスチャネルを利用できないため、切り替えを中止しました。アプリを再起動してから再試行してください。",
    ),
    "coreSwitchCheckUnresponsive": MessageLookupByLibrary.simpleMessage(
      "sing-box サービスが設定チェックに応答しなかったため、切り替えを中止しました。設定が無効という意味ではありません。しばらくしてから再試行してください。",
    ),
    "coreSwitchFailed": MessageLookupByLibrary.simpleMessage(
      "切り替えに失敗しました。元のコアには影響ありません。しばらくしてから再試行してください。",
    ),
    "coreSwitchFailureDetail": m6,
    "coreSwitchNoProfile": MessageLookupByLibrary.simpleMessage(
      "プロファイルが選択されていません。プロファイル画面でプロファイルを選んでから、コアを切り替えてください。",
    ),
    "coreSwitchNotRenderable": m7,
    "coreSwitchPlatformUnsupported": MessageLookupByLibrary.simpleMessage(
      "このプラットフォームでは sing-box への切り替えに対応していません。mihomo コアをそのまま使ってください。",
    ),
    "coreSwitchProfileUnreadable": MessageLookupByLibrary.simpleMessage(
      "現在のプロファイルが空か、読み取れません。プロファイルを確認してから再試行してください。",
    ),
    "coreSwitchRestoring": MessageLookupByLibrary.simpleMessage(
      "切り替えに失敗しました。元のコアを復旧しています…",
    ),
    "coreSwitchRollbackFailed": MessageLookupByLibrary.simpleMessage(
      "切り替えに失敗し、元のコアも自動で復旧できませんでした。ダッシュボードでコアを手動で起動してください。",
    ),
    "coreSwitchStartFailed": m8,
    "coreSwitchStartFailedRestored": m9,
    "coreSwitchStarting": m10,
    "coreSwitchStopFailed": MessageLookupByLibrary.simpleMessage(
      "現在のコアを停止できなかったため、切り替えを中止しました。しばらくしてから再試行するか、ダッシュボードで先にコアを手動で停止してください。",
    ),
    "coreSwitchStopping": MessageLookupByLibrary.simpleMessage(
      "現在のコアを停止しています…",
    ),
    "coreSwitchTitle": MessageLookupByLibrary.simpleMessage("コアの切り替え"),
    "country": MessageLookupByLibrary.simpleMessage("地域"),
    "crashDetected": MessageLookupByLibrary.simpleMessage("クラッシュを検出しました"),
    "crashDetectedTip": m11,
    "create": MessageLookupByLibrary.simpleMessage("作成"),
    "createProfileFromUrlTip": m12,
    "currentExit": MessageLookupByLibrary.simpleMessage("現在の出口"),
    "custom": MessageLookupByLibrary.simpleMessage("カスタム"),
    "customIssueCoreRejected": m13,
    "customIssueDialerLoop": m14,
    "customIssueDuplicateName": m15,
    "customIssueEmptyName": MessageLookupByLibrary.simpleMessage("名前が空です"),
    "customIssueGroupLoop": m16,
    "customIssueInvalidEmptyFallback": m17,
    "customIssueInvalidFilter": m18,
    "customIssueMissingDialer": m19,
    "customIssueMissingProviders": m20,
    "customIssueMissingProxies": m21,
    "customIssueNoProxySource": MessageLookupByLibrary.simpleMessage(
      "プロキシもプロキシプロバイダーも選択されていないため、コアはこのグループを拒否します",
    ),
    "customIssueReservedName": m22,
    "cut": MessageLookupByLibrary.simpleMessage("切り取り"),
    "dark": MessageLookupByLibrary.simpleMessage("ダーク"),
    "dashboard": MessageLookupByLibrary.simpleMessage("ダッシュボード"),
    "databaseWriteFailedTip": MessageLookupByLibrary.simpleMessage(
      "変更の保存に失敗したため、元に戻しました。しばらくしてから再試行してください。繰り返す場合はアプリを再起動して再試行してください。",
    ),
    "daysAgo": m23,
    "daysAgoShort": m24,
    "defaultSelected": MessageLookupByLibrary.simpleMessage("デフォルトの選択"),
    "defaultText": MessageLookupByLibrary.simpleMessage("デフォルト"),
    "delay": MessageLookupByLibrary.simpleMessage("遅延"),
    "delayFailed": MessageLookupByLibrary.simpleMessage("失敗"),
    "delayStabilityFailures": m25,
    "delayStabilityRecent": m26,
    "delayTest": MessageLookupByLibrary.simpleMessage("遅延テスト"),
    "delete": MessageLookupByLibrary.simpleMessage("削除"),
    "deleteMultipTip": m27,
    "deleteSsidsTip": m28,
    "deleteTip": m29,
    "desc": MessageLookupByLibrary.simpleMessage(
      "ClashMetaベースのマルチプラットフォーム対応プロキシクライアント。シンプルで使いやすく、オープンソースで広告もありません。",
    ),
    "destination": MessageLookupByLibrary.simpleMessage("宛先"),
    "destinationGeoIP": MessageLookupByLibrary.simpleMessage("宛先GeoIP"),
    "destinationIPASN": MessageLookupByLibrary.simpleMessage("宛先IP ASN"),
    "details": m30,
    "detectionTip": MessageLookupByLibrary.simpleMessage(
      "サードパーティAPIに依存しているため、参考値です",
    ),
    "developerMode": MessageLookupByLibrary.simpleMessage("データ保守"),
    "dialerProxy": MessageLookupByLibrary.simpleMessage("ダイヤラープロキシ"),
    "dialerProxyLoopStopped": m31,
    "direct": MessageLookupByLibrary.simpleMessage("ダイレクト"),
    "disableIcmpForwarding": MessageLookupByLibrary.simpleMessage(
      "ICMP 転送を無効化",
    ),
    "disableIcmpForwardingDesc": MessageLookupByLibrary.simpleMessage(
      "ICMP 転送を無効にすると TUN が ping に直接応答するため、ping に実際の遅延が表示されなくなります。",
    ),
    "disableKeepAlive": MessageLookupByLibrary.simpleMessage("TCP キープアライブを無効化"),
    "disableUDP": MessageLookupByLibrary.simpleMessage("UDPを無効化"),
    "disabled": MessageLookupByLibrary.simpleMessage("無効"),
    "discardChanges": MessageLookupByLibrary.simpleMessage("変更を破棄しますか？"),
    "disclaimer": MessageLookupByLibrary.simpleMessage("免責事項"),
    "disclaimerAcceptContent": MessageLookupByLibrary.simpleMessage(
      "本ソフトウェアをインストール、複製または使用した時点で、本声明のすべての内容を読み、同意したものとみなされます。いずれかの条項に同意いただけない場合は、直ちに使用を中止し、本ソフトウェアをアンインストールしてください。",
    ),
    "disclaimerAcceptTitle": MessageLookupByLibrary.simpleMessage("声明への同意"),
    "disclaimerAcknowledgeLabel": MessageLookupByLibrary.simpleMessage(
      "この声明を読み、理解しました",
    ),
    "disclaimerAcknowledgeTip": MessageLookupByLibrary.simpleMessage(
      "内容を理解したことを確認するため、以下の声明を読み、下のチェックボックスをオンにしてください：",
    ),
    "disclaimerAcknowledgeTitle": MessageLookupByLibrary.simpleMessage("声明の確認"),
    "disclaimerChangesContent": MessageLookupByLibrary.simpleMessage(
      "開発者はバージョンの更新に伴い本声明を変更することがあり、変更内容は新しいバージョンの公開とともに効力を生じます。更新後も本ソフトウェアを引き続き使用した場合、変更後の声明に同意したものとみなされます。",
    ),
    "disclaimerChangesTitle": MessageLookupByLibrary.simpleMessage("本声明の変更"),
    "disclaimerDesc": MessageLookupByLibrary.simpleMessage(
      "Vessel（以下「本ソフトウェア」）をご利用になる前に、本声明の内容をよくお読みになり、十分にご理解ください。「同意する」をタップすると、以下のすべての条項を読み、理解し、承諾したものとみなされます。同意いただけない場合は「終了」をタップし、本ソフトウェアの使用を中止してください。",
    ),
    "disclaimerLiabilityContent": MessageLookupByLibrary.simpleMessage(
      "適用法で認められる最大限の範囲において、開発者およびすべての貢献者は、本ソフトウェアの使用または使用不能に起因する直接的、間接的、偶発的、特別、懲罰的または結果的な損害（データの消失、機器の損傷、ネットワーク障害、業務の中断、逸失利益、およびそれに起因する法的紛争を含むがこれらに限らない）について、その可能性を知らされていた場合であっても、一切責任を負いません。",
    ),
    "disclaimerLiabilityTitle": MessageLookupByLibrary.simpleMessage("責任の制限"),
    "disclaimerLicenseContent": MessageLookupByLibrary.simpleMessage(
      "本ソフトウェアは GPL-3.0 ライセンスのもとでオープンソースとして公開されています。同ライセンスを遵守する限り、自由に使用、改変、再配布できますが、派生物も GPL-3.0 で公開し、原著作者の著作権表示を保持する必要があります。\n\n本ソフトウェアに含まれるサードパーティのコンポーネント（Clash.Meta コアを含む）は、それぞれのライセンスに従います。改変版や再配布版に起因する問題について、原著作者は責任を負いません。",
    ),
    "disclaimerLicenseTitle": MessageLookupByLibrary.simpleMessage(
      "オープンソースライセンス",
    ),
    "disclaimerNoServiceStatement": MessageLookupByLibrary.simpleMessage(
      "本ソフトウェア自体は、プロキシサーバー、ノード、サブスクリプション、ネットワーク接続サービスを一切提供しておらず、それらのサービス提供者と提携、代理、保証の関係はありません。",
    ),
    "disclaimerPrivacyContent": MessageLookupByLibrary.simpleMessage(
      "本ソフトウェアは、サブスクリプション URL、ノード情報、設定内容、閲覧したウェブサイト、接続記録、通信内容、ログを収集またはアップロードしません。これらのデータは端末内にのみ保存され、開発者がアクセスすることはできません。\n\n本ソフトウェアが外部ネットワークにアクセスするのは、プロファイル更新時に指定されたサブスクリプション URL へアクセスする場合や、アップデート確認時に GitHub へアクセスする場合など、該当する機能を使用したときのみです。\n\n本ソフトウェアには、どのプラットフォームでも統計やクラッシュレポートのサービスは一切組み込まれていません。",
    ),
    "disclaimerPrivacyTitle": MessageLookupByLibrary.simpleMessage(
      "データ収集とプライバシー",
    ),
    "disclaimerResponsibilityContent": MessageLookupByLibrary.simpleMessage(
      "お住まいの国または地域で本ソフトウェアの使用が合法であることはご自身で確認する必要があり、本ソフトウェアを使用したすべての行為とその結果について、ご自身が単独で法的責任を負います。\n\nインポートするサブスクリプション、ノード、設定はご自身の判断で選択したものです。その出所の適法性、内容の安全性、サービスの安定性については、利用者と各提供者の間で解決してください。",
    ),
    "disclaimerResponsibilityTitle": MessageLookupByLibrary.simpleMessage(
      "利用者の責任",
    ),
    "disclaimerRestateHint": MessageLookupByLibrary.simpleMessage("上記の声明を入力"),
    "disclaimerRestateMismatch": MessageLookupByLibrary.simpleMessage(
      "声明の内容と一致しません",
    ),
    "disclaimerRestateTip": MessageLookupByLibrary.simpleMessage(
      "内容を理解したことを確認するため、以下の声明を下の入力欄に正確に入力してください：",
    ),
    "disclaimerRestateTitle": MessageLookupByLibrary.simpleMessage("声明の復唱"),
    "disclaimerSoftwareContent": MessageLookupByLibrary.simpleMessage(
      "本ソフトウェアは Clash.Meta（mihomo）コアをベースとしたオープンソースのネットワークプロキシクライアントであり、設定管理、ルールによる振り分け、トラフィック転送などのローカルツール機能のみを提供します。",
    ),
    "disclaimerSoftwareTitle": MessageLookupByLibrary.simpleMessage(
      "ソフトウェアの性質",
    ),
    "disclaimerThirdPartyContent": MessageLookupByLibrary.simpleMessage(
      "サブスクリプションリンク、設定ファイル、ルールセット、スクリプト、外部リソース、外部リンクはすべて第三者が提供するものであり、開発者はその適法性、正確性、安全性、可用性を審査または保証することはできず、また行いません。\n\nサードパーティのコンテンツの使用に起因する情報漏えい、財産上の損失、アカウント停止その他の損失は、利用者と第三者の間で解決するものとし、開発者は一切責任を負いません。",
    ),
    "disclaimerThirdPartyTitle": MessageLookupByLibrary.simpleMessage(
      "サードパーティのコンテンツ",
    ),
    "disclaimerUsageContent": MessageLookupByLibrary.simpleMessage(
      "本ソフトウェアは学習、交流、技術研究などの非商用目的でのみ使用できます。有償配布、抱き合わせ販売、商用サービスの一部としての利用、本ソフトウェアの名義での事業活動など、あらゆる商用目的での使用を固く禁じます。いかなる商業行為も本ソフトウェアおよび開発者とは一切関係ありません。\n\nお住まいの国または地域の法令に違反する目的での使用を固く禁じます。これには、法に基づくネットワークアクセス制限の回避、違法情報の拡散、サイバー攻撃、他者の権利の侵害などが含まれますが、これらに限りません。",
    ),
    "disclaimerUsageTitle": MessageLookupByLibrary.simpleMessage("使用の制限"),
    "disclaimerWarrantyContent": MessageLookupByLibrary.simpleMessage(
      "本ソフトウェアは「現状のまま」かつ「提供可能な範囲で」提供され、商品性、特定目的への適合性、非侵害、継続的な可用性、エラーやセキュリティ上の脆弱性がないことの保証を含め、明示または黙示を問わずいかなる保証も伴いません。\n\n開発者は、本ソフトウェアが利用者の要件を満たすこと、また中断やエラーなく動作することを保証しません。",
    ),
    "disclaimerWarrantyTitle": MessageLookupByLibrary.simpleMessage("無保証"),
    "disconnected": MessageLookupByLibrary.simpleMessage("切断済み"),
    "disconnecting": MessageLookupByLibrary.simpleMessage("切断中…"),
    "discoverNewVersion": MessageLookupByLibrary.simpleMessage(
      "新しいバージョンが見つかりました",
    ),
    "dnsHijackDesc": MessageLookupByLibrary.simpleMessage(
      "追加しない場合、ポート 53 宛てのすべての DNS 問い合わせをハイジャックします（any:53）。",
    ),
    "dnsHijacking": MessageLookupByLibrary.simpleMessage("DNSハイジャック"),
    "dnsMode": MessageLookupByLibrary.simpleMessage("DNSモード"),
    "dnsOverrideDesc": MessageLookupByLibrary.simpleMessage(
      "ここで追加した項目は、すべての URL・ファイルプロファイルの DNS を上書きします。追加していない項目はプロファイル自身の設定のままです。カスタムプロファイルの DNS はその内容で設定します。",
    ),
    "dnsQueries": MessageLookupByLibrary.simpleMessage("DNSクエリ"),
    "domain": MessageLookupByLibrary.simpleMessage("ドメイン"),
    "done": MessageLookupByLibrary.simpleMessage("完了"),
    "download": MessageLookupByLibrary.simpleMessage("ダウンロード"),
    "downloadViaRoute": m32,
    "downloadingSingBox": MessageLookupByLibrary.simpleMessage(
      "sing-box をダウンロード中…",
    ),
    "duration": MessageLookupByLibrary.simpleMessage("経過時間"),
    "edit": MessageLookupByLibrary.simpleMessage("編集"),
    "editRule": MessageLookupByLibrary.simpleMessage("ルールを編集"),
    "editSsid": MessageLookupByLibrary.simpleMessage("SSIDを編集"),
    "editorUnavailable": MessageLookupByLibrary.simpleMessage("エディターを利用できません"),
    "elapsed": MessageLookupByLibrary.simpleMessage("所要時間"),
    "emptyFallback": MessageLookupByLibrary.simpleMessage("空グループのフォールバック"),
    "emptyTip": m33,
    "en": MessageLookupByLibrary.simpleMessage("英語"),
    "enabled": MessageLookupByLibrary.simpleMessage("有効"),
    "entries": MessageLookupByLibrary.simpleMessage(" 件"),
    "error": MessageLookupByLibrary.simpleMessage("エラー"),
    "errorDetails": MessageLookupByLibrary.simpleMessage("エラーの詳細"),
    "es": MessageLookupByLibrary.simpleMessage("スペイン語"),
    "exclude": MessageLookupByLibrary.simpleMessage("最近のタスクから隠す"),
    "excludeDstPort": MessageLookupByLibrary.simpleMessage("除外宛先ポート"),
    "excludeDstPortDesc": MessageLookupByLibrary.simpleMessage(
      "除外宛先ポートへの通信は TUN を通りません。",
    ),
    "excludeFilter": MessageLookupByLibrary.simpleMessage("除外フィルター"),
    "excludeInterface": MessageLookupByLibrary.simpleMessage("除外インターフェース"),
    "excludeInterfaceDesc": MessageLookupByLibrary.simpleMessage(
      "docker0 などの除外インターフェースから入る通信は TUN を通りません。",
    ),
    "excludeSrcPort": MessageLookupByLibrary.simpleMessage("除外送信元ポート"),
    "excludeSrcPortDesc": MessageLookupByLibrary.simpleMessage(
      "除外送信元ポートからの通信は TUN を通りません。",
    ),
    "excludeSsids": MessageLookupByLibrary.simpleMessage("除外SSID"),
    "excludeSsidsDesc": MessageLookupByLibrary.simpleMessage(
      "除外した SSID の Wi-Fi に接続すると、アプリの実行状態が自動的に切り替わります。",
    ),
    "excludeUid": MessageLookupByLibrary.simpleMessage("除外ユーザー ID"),
    "excludeUidDesc": MessageLookupByLibrary.simpleMessage(
      "除外ユーザー ID のプロセスの通信は TUN を通りません。",
    ),
    "existsTip": m34,
    "exit": MessageLookupByLibrary.simpleMessage("終了"),
    "exitFullScreen": MessageLookupByLibrary.simpleMessage("全画面表示を終了"),
    "expectedStatus": MessageLookupByLibrary.simpleMessage("期待するステータス"),
    "expireTime": MessageLookupByLibrary.simpleMessage("有効期限"),
    "exportFile": MessageLookupByLibrary.simpleMessage("ファイルをエクスポート"),
    "exportLogs": MessageLookupByLibrary.simpleMessage("ログをエクスポート"),
    "exportSuccess": MessageLookupByLibrary.simpleMessage("エクスポートが完了しました"),
    "externalController": MessageLookupByLibrary.simpleMessage("外部コントローラー"),
    "externalControllerDesc": MessageLookupByLibrary.simpleMessage(
      "外部コントローラーを有効にすると、ポート 9090 でコアを制御できます。",
    ),
    "externalControllerSecret": MessageLookupByLibrary.simpleMessage(
      "外部コントローラーのシークレット",
    ),
    "externalLink": MessageLookupByLibrary.simpleMessage("外部リンク"),
    "extraLarge": MessageLookupByLibrary.simpleMessage("特大"),
    "failedCount": m35,
    "failedItem": m36,
    "fakeipFilter": MessageLookupByLibrary.simpleMessage("Fake-IPフィルター"),
    "fakeipFilterMode": MessageLookupByLibrary.simpleMessage("Fake-IPフィルターモード"),
    "fakeipFilterModeDesc": MessageLookupByLibrary.simpleMessage(
      "Fake-IP フィルターモードでは、blacklist は一致を除外、whitelist は一致のみ、rule はルールで判定します。",
    ),
    "fakeipRange": MessageLookupByLibrary.simpleMessage("Fake-IP範囲"),
    "fakeipRange6": MessageLookupByLibrary.simpleMessage("Fake-IP範囲（IPv6）"),
    "fakeipTtl": MessageLookupByLibrary.simpleMessage("Fake-IP TTL"),
    "fallbackFilter": MessageLookupByLibrary.simpleMessage("フォールバックフィルター"),
    "file": MessageLookupByLibrary.simpleMessage("ファイル"),
    "fileDesc": MessageLookupByLibrary.simpleMessage("プロファイルファイルを直接アップロードします"),
    "fileIsUpdate": MessageLookupByLibrary.simpleMessage(
      "ファイルが変更されています。変更を保存しますか？",
    ),
    "filter": MessageLookupByLibrary.simpleMessage("フィルター"),
    "filters": MessageLookupByLibrary.simpleMessage("フィルター"),
    "findProcessMode": MessageLookupByLibrary.simpleMessage("プロセス検出"),
    "firstRunImportHint": MessageLookupByLibrary.simpleMessage(
      "最初のステップ：購読リンクまたは設定ファイルをインポートしてください。",
    ),
    "followSystem": MessageLookupByLibrary.simpleMessage("システムに従う"),
    "fontSize": MessageLookupByLibrary.simpleMessage("サイズ"),
    "forceDnsMapping": MessageLookupByLibrary.simpleMessage("DNSマッピングを強制"),
    "forceDomain": MessageLookupByLibrary.simpleMessage("強制するドメイン"),
    "forceRestartCoreTip": MessageLookupByLibrary.simpleMessage(
      "コアを強制再起動してもよろしいですか？",
    ),
    "fr": MessageLookupByLibrary.simpleMessage("フランス語"),
    "general": MessageLookupByLibrary.simpleMessage("一般"),
    "geoResources": MessageLookupByLibrary.simpleMessage("Geo"),
    "geoSkipped": m37,
    "geoUpdated": m38,
    "geodataLoader": MessageLookupByLibrary.simpleMessage("Geo低メモリモード"),
    "global": MessageLookupByLibrary.simpleMessage("グローバル"),
    "go": MessageLookupByLibrary.simpleMessage("開く"),
    "goDownload": MessageLookupByLibrary.simpleMessage("ダウンロードへ"),
    "grid": MessageLookupByLibrary.simpleMessage("グリッド"),
    "hasCacheChange": MessageLookupByLibrary.simpleMessage("変更をキャッシュしますか？"),
    "healthCheck": MessageLookupByLibrary.simpleMessage("ヘルスチェック"),
    "helperCorruptTip": MessageLookupByLibrary.simpleMessage(
      "Helper サービスが利用できないため、TUN モードを有効にできません。Vessel を再インストールしてください。",
    ),
    "hex": MessageLookupByLibrary.simpleMessage("16進数"),
    "hideIp": MessageLookupByLibrary.simpleMessage("IP を隠す"),
    "hidePassword": MessageLookupByLibrary.simpleMessage("パスワードを隠す"),
    "hideTimeoutProxies": MessageLookupByLibrary.simpleMessage(
      "タイムアウトしたプロキシを隠す",
    ),
    "hideTimeoutProxiesDesc": MessageLookupByLibrary.simpleMessage(
      "前回の遅延テストがタイムアウトしたプロキシを表示しない",
    ),
    "hopInterval": MessageLookupByLibrary.simpleMessage("ホップ間隔"),
    "host": MessageLookupByLibrary.simpleMessage("ホスト"),
    "hours": MessageLookupByLibrary.simpleMessage("時間"),
    "hoursAgo": m39,
    "hoursAgoShort": m40,
    "hue": MessageLookupByLibrary.simpleMessage("色相"),
    "icon": MessageLookupByLibrary.simpleMessage("アイコン"),
    "iconRecords": MessageLookupByLibrary.simpleMessage("アイコン履歴"),
    "ignoreBatteryOptimization": MessageLookupByLibrary.simpleMessage(
      "電池の最適化を無視",
    ),
    "importFile": MessageLookupByLibrary.simpleMessage("ファイルからインポート"),
    "importFromLink": MessageLookupByLibrary.simpleMessage("リンクからインポート"),
    "importingProfile": MessageLookupByLibrary.simpleMessage("プロファイルをインポート中…"),
    "inUse": MessageLookupByLibrary.simpleMessage("使用中"),
    "inbound": MessageLookupByLibrary.simpleMessage("インバウンド"),
    "includeInterface": MessageLookupByLibrary.simpleMessage("対象インターフェース"),
    "includeInterfaceDesc": MessageLookupByLibrary.simpleMessage(
      "対象インターフェースから入る通信だけが TUN を通り、除外インターフェースは無効になります。",
    ),
    "includeUid": MessageLookupByLibrary.simpleMessage("対象ユーザー ID"),
    "includeUidDesc": MessageLookupByLibrary.simpleMessage(
      "対象ユーザー ID のプロセスの通信だけが TUN を通ります。",
    ),
    "infiniteTime": MessageLookupByLibrary.simpleMessage("無期限"),
    "init": MessageLookupByLibrary.simpleMessage("初期化"),
    "initFailed": MessageLookupByLibrary.simpleMessage("起動に失敗しました"),
    "initFailedTip": MessageLookupByLibrary.simpleMessage(
      "Vessel の起動中にエラーが発生したため、続行できません。詳細をコピーして問題を報告できます。繰り返し発生する場合は、データを消去すると起動できるようになることがあります。",
    ),
    "initiator": MessageLookupByLibrary.simpleMessage("発信元"),
    "inputRuleContent": MessageLookupByLibrary.simpleMessage("ルールの内容を入力してください"),
    "installedAppsPermissionDeniedMessage":
        MessageLookupByLibrary.simpleMessage(
          "アプリ一覧の権限が拒否されたため、インストール済みアプリを取得できません。システム設定から手動で許可してください。",
        ),
    "installedAppsPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "このシステムでは、許可するまでインストール済みアプリの一覧が提供されません。許可すると、アプリごとのプロキシを設定できます。",
    ),
    "installedAppsPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "アプリ一覧の権限が必要です",
    ),
    "intelligentSelected": MessageLookupByLibrary.simpleMessage("スマート選択"),
    "interfaceName": MessageLookupByLibrary.simpleMessage("インターフェース名"),
    "interfaceNameDesc": MessageLookupByLibrary.simpleMessage(
      "インターフェース名は、アウトバウンド接続に使用するネットワークインターフェースです。",
    ),
    "interfaceNameMode": MessageLookupByLibrary.simpleMessage(
      "アウトバウンドインターフェース",
    ),
    "interfaceNameModeClear": MessageLookupByLibrary.simpleMessage("クリア"),
    "interfaceNameModeCustom": MessageLookupByLibrary.simpleMessage("カスタム"),
    "interfaceNameModeFollow": MessageLookupByLibrary.simpleMessage("設定に従う"),
    "internet": MessageLookupByLibrary.simpleMessage("インターネット"),
    "interval": MessageLookupByLibrary.simpleMessage("間隔"),
    "invalidBackupFile": MessageLookupByLibrary.simpleMessage(
      "無効なバックアップファイル。このアプリでエクスポートしたバックアップファイルを選んで再試行してください。",
    ),
    "invalidCidrContent": MessageLookupByLibrary.simpleMessage(
      "192.168.0.0/16 のような CIDR 形式の IP 範囲を入力してください",
    ),
    "invalidDscpContent": MessageLookupByLibrary.simpleMessage(
      "DSCP マークは 63 を超えられません",
    ),
    "invalidIconSet": MessageLookupByLibrary.simpleMessage("有効なアイコンセットではありません"),
    "invalidLinkTip": MessageLookupByLibrary.simpleMessage(
      "サブスクリプションリンクまたはプロキシの共有リンクではありません。完全なサブスクリプションリンクまたはプロキシ共有リンクを貼り付けて再試行してください。",
    ),
    "invalidListenContent": MessageLookupByLibrary.simpleMessage(
      "0.0.0.0:1053 のようなアドレスとポートを入力してください",
    ),
    "invalidNetworkContent": MessageLookupByLibrary.simpleMessage(
      "tcp または udp のみ対応しています",
    ),
    "invalidPolicy": m41,
    "invalidProfileQrcode": MessageLookupByLibrary.simpleMessage(
      "このQRコードにはプロファイルのリンクが含まれていません。サブスクリプションまたはプロファイルのリンクを含むQRコードをスキャンするか、リンクでインポートしてください。",
    ),
    "invalidRangeContent": MessageLookupByLibrary.simpleMessage(
      "80 や 8000-9000 のような数値または範囲を / 区切りで入力してください",
    ),
    "invalidRuleSet": m42,
    "invalidSubRule": m43,
    "ipAddress": MessageLookupByLibrary.simpleMessage("IP アドレス"),
    "ipAsn": MessageLookupByLibrary.simpleMessage("ASN"),
    "ipExit": MessageLookupByLibrary.simpleMessage("出口"),
    "ipFlagAbuser": MessageLookupByLibrary.simpleMessage("不正利用の履歴"),
    "ipFlagProxy": MessageLookupByLibrary.simpleMessage("プロキシ"),
    "ipFlagTor": MessageLookupByLibrary.simpleMessage("Tor"),
    "ipFlagVpn": MessageLookupByLibrary.simpleMessage("VPN"),
    "ipFlags": MessageLookupByLibrary.simpleMessage("検出"),
    "ipOrganization": MessageLookupByLibrary.simpleMessage("組織"),
    "ipQualityFailed": MessageLookupByLibrary.simpleMessage(
      "IP タイプを判定できませんでした",
    ),
    "ipQualityGood": MessageLookupByLibrary.simpleMessage("良好"),
    "ipQualityLevel": MessageLookupByLibrary.simpleMessage("レベル"),
    "ipQualityNormal": MessageLookupByLibrary.simpleMessage("普通"),
    "ipQualityRetry": MessageLookupByLibrary.simpleMessage("再確認"),
    "ipQualityRisky": MessageLookupByLibrary.simpleMessage("リスクあり"),
    "ipQualitySource": MessageLookupByLibrary.simpleMessage("採用したソース"),
    "ipQualitySources": MessageLookupByLibrary.simpleMessage("各ソース"),
    "ipSourceIpMismatch": MessageLookupByLibrary.simpleMessage(
      "アウトバウンド IP が不一致",
    ),
    "ipSourceNoType": MessageLookupByLibrary.simpleMessage("判定不可"),
    "ipSourceRateLimited": MessageLookupByLibrary.simpleMessage("レート制限"),
    "ipType": MessageLookupByLibrary.simpleMessage("タイプ"),
    "ipTypeBusiness": MessageLookupByLibrary.simpleMessage("ビジネス"),
    "ipTypeHosting": MessageLookupByLibrary.simpleMessage("データセンター"),
    "ipTypeMobile": MessageLookupByLibrary.simpleMessage("モバイル回線"),
    "ipTypeResidential": MessageLookupByLibrary.simpleMessage("住宅"),
    "ipVersion": MessageLookupByLibrary.simpleMessage("IP バージョン"),
    "ipv6Desc": MessageLookupByLibrary.simpleMessage(
      "IPv6 トラフィックは IPv6 が有効なときだけ受信します。",
    ),
    "ipv6InboundDesc": MessageLookupByLibrary.simpleMessage(
      "IPv6 を有効にすると、VPN で IPv6 インバウンドを許可します。",
    ),
    "ipv6Timeout": MessageLookupByLibrary.simpleMessage("IPv6タイムアウト（ms）"),
    "itemsCount": m44,
    "ja": MessageLookupByLibrary.simpleMessage("日本語"),
    "justNow": MessageLookupByLibrary.simpleMessage("たった今"),
    "keepAliveIdle": MessageLookupByLibrary.simpleMessage("TCP キープアライブ待機時間"),
    "keepAliveIntervalDesc": MessageLookupByLibrary.simpleMessage(
      "TCPキープアライブ間隔",
    ),
    "kernel": MessageLookupByLibrary.simpleMessage("カーネル"),
    "key": MessageLookupByLibrary.simpleMessage("キー"),
    "ko": MessageLookupByLibrary.simpleMessage("韓国語"),
    "label": MessageLookupByLibrary.simpleMessage("ラベル"),
    "language": MessageLookupByLibrary.simpleMessage("言語"),
    "large": MessageLookupByLibrary.simpleMessage("大"),
    "launchInterrupted": MessageLookupByLibrary.simpleMessage("起動が完了しませんでした"),
    "launchInterruptedTip": MessageLookupByLibrary.simpleMessage(
      "前回、アプリは起動中に予期せず終了しました。今回の自動セットアップはスキップしました。手動で起動して再試行できます。",
    ),
    "light": MessageLookupByLibrary.simpleMessage("ライト"),
    "lineIssueTip": m45,
    "lineWrap": MessageLookupByLibrary.simpleMessage("折り返し"),
    "link": MessageLookupByLibrary.simpleMessage("リンク"),
    "linkDesc": MessageLookupByLibrary.simpleMessage(
      "サブスクリプションリンクまたはプロキシの共有リンクからプロファイルを取得します",
    ),
    "liquidGlass": MessageLookupByLibrary.simpleMessage("リキッドグラス"),
    "listDisplay": MessageLookupByLibrary.simpleMessage("リスト表示"),
    "listen": MessageLookupByLibrary.simpleMessage("リッスン"),
    "listenRoutingMark": MessageLookupByLibrary.simpleMessage("リッスンのルーティングマーク"),
    "listenRoutingMarkDesc": MessageLookupByLibrary.simpleMessage(
      "リッスンのルーティングマークは Linux でのみ有効です。",
    ),
    "liveConnections": MessageLookupByLibrary.simpleMessage("リアルタイム接続"),
    "loading": MessageLookupByLibrary.simpleMessage("読み込み中…"),
    "local": MessageLookupByLibrary.simpleMessage("ローカル"),
    "localNetworkDeniedTip": MessageLookupByLibrary.simpleMessage(
      "ローカルネットワークの権限が拒否されたため gvisor スタックを使用します。LAN にはアクセスできません。",
    ),
    "locationPermission": MessageLookupByLibrary.simpleMessage("位置情報の権限"),
    "locationPermissionDeniedMessage": MessageLookupByLibrary.simpleMessage(
      "位置情報の権限が拒否されたため、現在の Wi-Fi 名を取得できません。システム設定で位置情報の権限を手動で有効にしてください。",
    ),
    "locationPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "システムの要件により、Wi-Fi 名の取得には位置情報の権限が必要です。Android では「常に許可」を選択してください。そうしないと、アプリがバックグラウンドにあるときに Wi-Fi 名を取得できません。",
    ),
    "locationPermissionGuide": m46,
    "locationPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "位置情報の権限が必要です",
    ),
    "log": MessageLookupByLibrary.simpleMessage("ログ"),
    "logLevel": MessageLookupByLibrary.simpleMessage("ログレベル"),
    "logcat": MessageLookupByLibrary.simpleMessage("ログキャプチャ"),
    "logcatDesc": MessageLookupByLibrary.simpleMessage(
      "ログキャプチャを無効にすると、ログの入り口が非表示になります。",
    ),
    "logs": MessageLookupByLibrary.simpleMessage("ログ"),
    "logsAndDiagnostics": MessageLookupByLibrary.simpleMessage("ログと診断"),
    "logsRetentionNote": m47,
    "loopback": MessageLookupByLibrary.simpleMessage("UWP ループバック解除"),
    "loose": MessageLookupByLibrary.simpleMessage("ゆったり"),
    "mainScreen": MessageLookupByLibrary.simpleMessage("メイン"),
    "matchCase": MessageLookupByLibrary.simpleMessage("大文字と小文字を区別"),
    "matchSourceIp": MessageLookupByLibrary.simpleMessage("送信元IPにマッチ"),
    "matchTarget": MessageLookupByLibrary.simpleMessage("MATCH-TARGET"),
    "maxFailedTimes": MessageLookupByLibrary.simpleMessage("最大失敗回数"),
    "maxLengthTip": m48,
    "maximize": MessageLookupByLibrary.simpleMessage("最大化"),
    "memoryInfo": MessageLookupByLibrary.simpleMessage("メモリ情報"),
    "mihomoOnly": MessageLookupByLibrary.simpleMessage("mihomo のみ"),
    "mihomoOnlyNote": MessageLookupByLibrary.simpleMessage(
      "コアが mihomo のときのみ適用されます。",
    ),
    "minimize": MessageLookupByLibrary.simpleMessage("最小化"),
    "minimizeOnExit": MessageLookupByLibrary.simpleMessage("終了時に最小化"),
    "minutes": MessageLookupByLibrary.simpleMessage("分"),
    "minutesAgo": m49,
    "minutesAgoShort": m50,
    "mode": MessageLookupByLibrary.simpleMessage("モード"),
    "monthsAgo": m51,
    "monthsAgoShort": m52,
    "more": MessageLookupByLibrary.simpleMessage("その他"),
    "name": MessageLookupByLibrary.simpleMessage("名前"),
    "nameResolution": MessageLookupByLibrary.simpleMessage("名前解決"),
    "network": MessageLookupByLibrary.simpleMessage("ネットワーク"),
    "networkAccessDeniedError": m53,
    "networkBadResponseError": m54,
    "networkCancelledError": MessageLookupByLibrary.simpleMessage(
      "リクエストはキャンセルされました",
    ),
    "networkConnectionError": MessageLookupByLibrary.simpleMessage(
      "サーバーに接続できませんでした。ネットワーク接続またはプロキシ設定を確認してください",
    ),
    "networkHostLookupError": MessageLookupByLibrary.simpleMessage(
      "サーバーのアドレスを解決できませんでした。URL が正しいこと、DNS が使えることを確認してください",
    ),
    "networkNotFoundError": m55,
    "networkRateLimitedError": MessageLookupByLibrary.simpleMessage(
      "リクエストが多すぎます（HTTP 429）。しばらく待ってから再試行してください",
    ),
    "networkRequestFailed": m56,
    "networkServerError": m57,
    "networkSpeed": MessageLookupByLibrary.simpleMessage("ネットワーク速度"),
    "networkTakeover": MessageLookupByLibrary.simpleMessage("トラフィックの引き継ぎ"),
    "networkTimeoutError": MessageLookupByLibrary.simpleMessage(
      "リクエストがタイムアウトしました。ネットワークまたはプロキシを確認してから再試行してください",
    ),
    "networkTlsError": MessageLookupByLibrary.simpleMessage(
      "安全な接続に失敗しました。サーバー証明書が無効か、接続が傍受されている可能性があります。リンクが正しく、システム時刻が正確か確認してから再試行してください。",
    ),
    "nextMatch": MessageLookupByLibrary.simpleMessage("次の一致"),
    "noData": MessageLookupByLibrary.simpleMessage("データがありません"),
    "noLongerRemind": MessageLookupByLibrary.simpleMessage("今後表示しない"),
    "noNetworkApp": MessageLookupByLibrary.simpleMessage("ネットワーク不使用アプリ"),
    "noProfileSelected": MessageLookupByLibrary.simpleMessage(
      "プロファイルが選択されていません",
    ),
    "noResolve": MessageLookupByLibrary.simpleMessage("IPを解決しない"),
    "noResolveHostname": MessageLookupByLibrary.simpleMessage("ホスト名を解決しない"),
    "noSearchResults": MessageLookupByLibrary.simpleMessage("一致する結果はありません"),
    "nodes": MessageLookupByLibrary.simpleMessage("ノード"),
    "none": MessageLookupByLibrary.simpleMessage("なし"),
    "notRunning": MessageLookupByLibrary.simpleMessage("停止中"),
    "notSelectedTip": MessageLookupByLibrary.simpleMessage(
      "現在のプロキシグループは選択できません",
    ),
    "nullProfileDesc": MessageLookupByLibrary.simpleMessage(
      "プロファイルを追加して始めましょう",
    ),
    "nullTip": m58,
    "numberRangeTip": m59,
    "numberTip": m60,
    "obfs": MessageLookupByLibrary.simpleMessage("難読化"),
    "obfsHost": MessageLookupByLibrary.simpleMessage("難読化ホスト"),
    "obfsMode": MessageLookupByLibrary.simpleMessage("難読化モード"),
    "obfsParam": MessageLookupByLibrary.simpleMessage("難読化パラメータ"),
    "obfsPassword": MessageLookupByLibrary.simpleMessage("難読化パスワード"),
    "onDemand": MessageLookupByLibrary.simpleMessage("オンデマンド"),
    "onlyStatisticsProxy": MessageLookupByLibrary.simpleMessage(
      "プロキシトラフィックのみ集計",
    ),
    "optional": MessageLookupByLibrary.simpleMessage("任意"),
    "options": MessageLookupByLibrary.simpleMessage("オプション"),
    "other": MessageLookupByLibrary.simpleMessage("その他"),
    "outbound": MessageLookupByLibrary.simpleMessage("アウトバウンド"),
    "outboundIp": MessageLookupByLibrary.simpleMessage("アウトバウンド IP"),
    "outboundProbeFailed": MessageLookupByLibrary.simpleMessage(
      "出口プローブに失敗しました",
    ),
    "outboundProbeFailedNextStep": MessageLookupByLibrary.simpleMessage(
      "コアは動作中です。プローブ先に到達できない可能性があります。再試行するか、ノードを切り替えてください。",
    ),
    "overrideEntries": MessageLookupByLibrary.simpleMessage("上書き項目"),
    "parsePureIp": MessageLookupByLibrary.simpleMessage("純粋なIPを解析"),
    "password": MessageLookupByLibrary.simpleMessage("パスワード"),
    "paste": MessageLookupByLibrary.simpleMessage("貼り付け"),
    "pickFromAlbum": MessageLookupByLibrary.simpleMessage("アルバムから選択"),
    "pinWindow": MessageLookupByLibrary.simpleMessage("最前面に固定"),
    "pleaseUploadValidQrcode": MessageLookupByLibrary.simpleMessage(
      "有効なQRコードをアップロードしてください",
    ),
    "plugin": MessageLookupByLibrary.simpleMessage("プラグイン"),
    "pluginHost": MessageLookupByLibrary.simpleMessage("プラグインホスト"),
    "pluginMode": MessageLookupByLibrary.simpleMessage("プラグインモード"),
    "ports": MessageLookupByLibrary.simpleMessage("ポート"),
    "preSharedKey": MessageLookupByLibrary.simpleMessage("事前共有鍵"),
    "prerequisites": MessageLookupByLibrary.simpleMessage("前提条件"),
    "previousMatch": MessageLookupByLibrary.simpleMessage("前の一致"),
    "privateKey": MessageLookupByLibrary.simpleMessage("秘密鍵"),
    "privateKeyPassphrase": MessageLookupByLibrary.simpleMessage("秘密鍵のパスフレーズ"),
    "process": MessageLookupByLibrary.simpleMessage("プロセス"),
    "profile": MessageLookupByLibrary.simpleMessage("プロファイル"),
    "profileAutoUpdateIntervalInvalidValidationDesc":
        MessageLookupByLibrary.simpleMessage(
          "有効な間隔を入力してください。0 より大きい分数を入力してください。例：60。",
        ),
    "profileAutoUpdateIntervalNullValidationDesc":
        MessageLookupByLibrary.simpleMessage("自動更新間隔を入力してください"),
    "profileCoreAndroidNote": MessageLookupByLibrary.simpleMessage(
      "Android では sing-box VPN ランタイムが引き継ぎます。",
    ),
    "profileCoreWindowsNote": MessageLookupByLibrary.simpleMessage(
      "Windows では sing-box がサブプロセスとして動作します。先にバイナリを配置してください。",
    ),
    "profileDeleted": m61,
    "profileHasUpdate": MessageLookupByLibrary.simpleMessage(
      "プロファイルが変更されています。自動更新を無効にしますか？",
    ),
    "profileImportedNextStepCurrent": MessageLookupByLibrary.simpleMessage(
      "現在のプロファイルに設定されました。ホーム画面のリングをタップして接続してください。",
    ),
    "profileImportedNextStepOther": MessageLookupByLibrary.simpleMessage(
      "プロファイル画面で選択して使用できます。",
    ),
    "profileImportedSummary": m62,
    "profileImportedSummaryUnknown": m63,
    "profileNameNullValidationDesc": MessageLookupByLibrary.simpleMessage(
      "プロファイル名を入力してください",
    ),
    "profileUrlInvalidValidationDesc": MessageLookupByLibrary.simpleMessage(
      "有効なプロファイルURLを入力してください。例：https://example.com/subscription。リンクが完全か確認して再試行してください。",
    ),
    "profileUrlNullValidationDesc": MessageLookupByLibrary.simpleMessage(
      "プロファイルのURLを入力してください",
    ),
    "profiles": MessageLookupByLibrary.simpleMessage("プロファイル"),
    "profilesImportedCount": m64,
    "profilesSort": MessageLookupByLibrary.simpleMessage("プロファイルの並べ替え"),
    "project": MessageLookupByLibrary.simpleMessage("プロジェクト"),
    "protocol": MessageLookupByLibrary.simpleMessage("プロトコル"),
    "protocolParam": MessageLookupByLibrary.simpleMessage("プロトコルパラメータ"),
    "proxies": MessageLookupByLibrary.simpleMessage("プロキシ"),
    "proxiesProfileLabel": m65,
    "proxyGroup": MessageLookupByLibrary.simpleMessage("プロキシグループ"),
    "proxyProviders": MessageLookupByLibrary.simpleMessage("プロキシプロバイダー"),
    "proxySettings": MessageLookupByLibrary.simpleMessage("プロキシと速度テスト"),
    "proxyType": MessageLookupByLibrary.simpleMessage("プロキシタイプ"),
    "pruneCache": MessageLookupByLibrary.simpleMessage("キャッシュを整理"),
    "pruneCacheDone": m66,
    "pruneCacheTip": MessageLookupByLibrary.simpleMessage(
      "どのプロファイルやプロバイダーからも参照されていない孤立キャッシュファイルを削除しますか？参照されているファイルは保持されます。",
    ),
    "publicKey": MessageLookupByLibrary.simpleMessage("公開鍵"),
    "pureBlack": MessageLookupByLibrary.simpleMessage("ピュアブラック"),
    "pureBlackMode": MessageLookupByLibrary.simpleMessage("ピュアブラックモード"),
    "qrcode": MessageLookupByLibrary.simpleMessage("QRコード"),
    "qrcodeDesc": MessageLookupByLibrary.simpleMessage(
      "QRコードをスキャンしてプロファイルを取得します",
    ),
    "quickActions": MessageLookupByLibrary.simpleMessage("クイック操作"),
    "quickEdit": MessageLookupByLibrary.simpleMessage("クイック編集"),
    "recentRequests": MessageLookupByLibrary.simpleMessage("最近のリクエスト"),
    "redo": MessageLookupByLibrary.simpleMessage("やり直す"),
    "regex": MessageLookupByLibrary.simpleMessage("正規表現"),
    "remote": MessageLookupByLibrary.simpleMessage("リモート"),
    "remoteDestination": MessageLookupByLibrary.simpleMessage("リモート宛先"),
    "remoteDnsResolve": MessageLookupByLibrary.simpleMessage("リモート DNS 解決"),
    "remove": MessageLookupByLibrary.simpleMessage("削除"),
    "rename": MessageLookupByLibrary.simpleMessage("名前を変更"),
    "replace": MessageLookupByLibrary.simpleMessage("置換"),
    "replaceAll": MessageLookupByLibrary.simpleMessage("すべて置換"),
    "request": MessageLookupByLibrary.simpleMessage("リクエスト"),
    "requests": MessageLookupByLibrary.simpleMessage("リクエスト"),
    "requestsAndUpdates": MessageLookupByLibrary.simpleMessage("リクエストと更新"),
    "required": MessageLookupByLibrary.simpleMessage("必須"),
    "reset": MessageLookupByLibrary.simpleMessage("リセット"),
    "resetPageChangesTip": MessageLookupByLibrary.simpleMessage(
      "このページには変更があります。リセットしてもよろしいですか？",
    ),
    "resetSettings": MessageLookupByLibrary.simpleMessage("設定をデフォルトに戻す"),
    "resetSettingsDataDesc": MessageLookupByLibrary.simpleMessage(
      "サブスクリプション、プロファイル、アカウントデータには影響しません。",
    ),
    "resetSettingsDesc": MessageLookupByLibrary.simpleMessage(
      "すべての設定をデフォルト（調整済みの工場出荷時デフォルト）に戻します。",
    ),
    "resetSettingsDone": MessageLookupByLibrary.simpleMessage("デフォルト設定に戻しました"),
    "resetSettingsReconnectDesc": MessageLookupByLibrary.simpleMessage(
      "実行中の接続は切断され、デフォルト設定で再接続します。",
    ),
    "resourceUpdateInterval": MessageLookupByLibrary.simpleMessage("自動更新間隔"),
    "resourceUpdateIntervalTip": MessageLookupByLibrary.simpleMessage(
      "自動更新間隔は0より大きくしてください",
    ),
    "resources": MessageLookupByLibrary.simpleMessage("リソース"),
    "respectRules": MessageLookupByLibrary.simpleMessage("ルールに従う"),
    "respectRulesDesc": MessageLookupByLibrary.simpleMessage(
      "ルールに従うを有効にすると DNS 接続がルールに従います。Proxy Server Nameserver の設定が必要です。",
    ),
    "restart": MessageLookupByLibrary.simpleMessage("再起動"),
    "restartCoreTip": MessageLookupByLibrary.simpleMessage("コアを再起動してもよろしいですか？"),
    "restore": MessageLookupByLibrary.simpleMessage("復元"),
    "restoreAllData": MessageLookupByLibrary.simpleMessage("すべてのデータを復元"),
    "restoreConvertedProfiles": m67,
    "restoreDefaults": MessageLookupByLibrary.simpleMessage("デフォルトに戻す"),
    "restoreOnlyConfig": MessageLookupByLibrary.simpleMessage("プロファイルのみ復元"),
    "restoreOverwriteAllTip": MessageLookupByLibrary.simpleMessage(
      "復元すると、現在のすべてのデータ（プロファイルと設定）がバックアップで上書きされます。上書きされたデータは元に戻せません。実行前に現在のデータのスナップショットを保存するので、ロールバックできます。続けますか？",
    ),
    "restoreOverwriteProfilesTip": MessageLookupByLibrary.simpleMessage(
      "復元すると、現在のプロファイルがバックアップの内容で上書きされます。上書きされたプロファイルは元に戻せません。実行前に現在のデータのスナップショットを保存するので、ロールバックできます。続けますか？",
    ),
    "restoreSnapshotSaved": m68,
    "restoreSuccess": MessageLookupByLibrary.simpleMessage("復元が完了しました"),
    "restoreUnconvertedProfiles": m69,
    "result": MessageLookupByLibrary.simpleMessage("結果"),
    "retry": MessageLookupByLibrary.simpleMessage("再試行"),
    "retryProbe": MessageLookupByLibrary.simpleMessage("プローブを再試行"),
    "routeAddress": MessageLookupByLibrary.simpleMessage("ルートアドレス"),
    "routeExcludeAddress": MessageLookupByLibrary.simpleMessage("ルート除外アドレス"),
    "routingTemplateDefault": MessageLookupByLibrary.simpleMessage(
      "Vessel デフォルト",
    ),
    "routingTemplateKeepOriginal": MessageLookupByLibrary.simpleMessage(
      "元の設定を保持",
    ),
    "ru": MessageLookupByLibrary.simpleMessage("ロシア語"),
    "rule": MessageLookupByLibrary.simpleMessage("ルール"),
    "ruleActionAndDesc": MessageLookupByLibrary.simpleMessage("論理ルール AND"),
    "ruleActionDomainDesc": MessageLookupByLibrary.simpleMessage("完全なドメインにマッチ"),
    "ruleActionDomainKeywordDesc": MessageLookupByLibrary.simpleMessage(
      "ドメインキーワードにマッチ",
    ),
    "ruleActionDomainRegexDesc": MessageLookupByLibrary.simpleMessage(
      "ドメインの正規表現でマッチ",
    ),
    "ruleActionDomainSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "ドメインサフィックスにマッチ",
    ),
    "ruleActionDomainWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "ワイルドカードでマッチ（* と ? のみ対応）",
    ),
    "ruleActionDscpDesc": MessageLookupByLibrary.simpleMessage(
      "DSCPマークにマッチ（tproxy udpインバウンドのみ）",
    ),
    "ruleActionDstPortDesc": MessageLookupByLibrary.simpleMessage(
      "宛先ポート範囲にマッチ",
    ),
    "ruleActionGeoipDesc": MessageLookupByLibrary.simpleMessage("IPの国コードにマッチ"),
    "ruleActionGeositeDesc": MessageLookupByLibrary.simpleMessage(
      "Geosite 内のドメインにマッチ",
    ),
    "ruleActionInNameDesc": MessageLookupByLibrary.simpleMessage("インバウンド名にマッチ"),
    "ruleActionInPortDesc": MessageLookupByLibrary.simpleMessage(
      "インバウンドポートにマッチ",
    ),
    "ruleActionInTypeDesc": MessageLookupByLibrary.simpleMessage(
      "インバウンドタイプにマッチ",
    ),
    "ruleActionInUserDesc": MessageLookupByLibrary.simpleMessage(
      "インバウンドユーザー名にマッチ（/ で複数指定可）",
    ),
    "ruleActionIpAsnDesc": MessageLookupByLibrary.simpleMessage(
      "IPが属するASNにマッチ",
    ),
    "ruleActionIpCidr6Desc": MessageLookupByLibrary.simpleMessage(
      "IPアドレス範囲にマッチ（IP-CIDR6 は別名です）",
    ),
    "ruleActionIpCidrDesc": MessageLookupByLibrary.simpleMessage(
      "IPアドレス範囲にマッチ",
    ),
    "ruleActionIpSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "IPサフィックス範囲にマッチ",
    ),
    "ruleActionMatchDesc": MessageLookupByLibrary.simpleMessage(
      "すべてのリクエストにマッチ（条件不要）",
    ),
    "ruleActionNetworkDesc": MessageLookupByLibrary.simpleMessage(
      "TCPまたはUDPにマッチ",
    ),
    "ruleActionNotDesc": MessageLookupByLibrary.simpleMessage("論理ルール NOT"),
    "ruleActionOrDesc": MessageLookupByLibrary.simpleMessage("論理ルール OR"),
    "ruleActionProcessNameDesc": MessageLookupByLibrary.simpleMessage(
      "プロセス名でマッチ（Androidではパッケージ名にマッチ）",
    ),
    "ruleActionProcessNameRegexDesc": MessageLookupByLibrary.simpleMessage(
      "プロセス名の正規表現でマッチ（Androidではパッケージ名にマッチ）",
    ),
    "ruleActionProcessNameWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "プロセス名のワイルドカードでマッチ（* と ? のみ対応）",
    ),
    "ruleActionProcessPathDesc": MessageLookupByLibrary.simpleMessage(
      "プロセスのフルパスでマッチ",
    ),
    "ruleActionProcessPathRegexDesc": MessageLookupByLibrary.simpleMessage(
      "プロセスパスの正規表現でマッチ",
    ),
    "ruleActionProcessPathWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "プロセスパスのワイルドカードでマッチ（* と ? のみ対応）",
    ),
    "ruleActionRematchNameDesc": MessageLookupByLibrary.simpleMessage(
      "再マッチ名にマッチ（複数は / で区切る）",
    ),
    "ruleActionRuleSetDesc": MessageLookupByLibrary.simpleMessage(
      "ルールセットを参照します。rule-providersの設定が必要です",
    ),
    "ruleActionSrcGeoipDesc": MessageLookupByLibrary.simpleMessage(
      "送信元IPの国コードにマッチ",
    ),
    "ruleActionSrcIpAsnDesc": MessageLookupByLibrary.simpleMessage(
      "送信元IPが属するASNにマッチ",
    ),
    "ruleActionSrcIpCidrDesc": MessageLookupByLibrary.simpleMessage(
      "送信元IPアドレス範囲にマッチ",
    ),
    "ruleActionSrcIpSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "送信元IPサフィックス範囲にマッチ",
    ),
    "ruleActionSrcPortDesc": MessageLookupByLibrary.simpleMessage(
      "送信元ポート範囲にマッチ",
    ),
    "ruleActionSubRuleDesc": MessageLookupByLibrary.simpleMessage(
      "サブルールへマッチします。括弧の使い方に注意してください",
    ),
    "ruleActionUidDesc": MessageLookupByLibrary.simpleMessage(
      "LinuxのユーザーIDにマッチ",
    ),
    "rulePresetBittorrentDirect": MessageLookupByLibrary.simpleMessage(
      "BitTorrent を直接接続",
    ),
    "rulePresetBlockDot": MessageLookupByLibrary.simpleMessage(
      "DNS over TLS をブロック",
    ),
    "rulePresetBlockLoopback": MessageLookupByLibrary.simpleMessage(
      "プロキシのループバックを防止",
    ),
    "rulePresetBlockQuic": MessageLookupByLibrary.simpleMessage("QUIC をブロック"),
    "rulePresetBlockStun": MessageLookupByLibrary.simpleMessage("STUN をブロック"),
    "rulePresetLanDirect": MessageLookupByLibrary.simpleMessage("LAN 直接接続"),
    "rulePresetSystemServicesDirect": MessageLookupByLibrary.simpleMessage(
      "Apple と Microsoft に直接接続",
    ),
    "ruleProviders": MessageLookupByLibrary.simpleMessage("ルールプロバイダー"),
    "ruleSetEmptyTip": MessageLookupByLibrary.simpleMessage(
      "ルールセットに使用できるエントリがありません",
    ),
    "ruleSetInvalidTip": MessageLookupByLibrary.simpleMessage(
      "この mrs ファイルを読み込めません。ファイルが完全で mrs 形式か確認してから再試行してください。",
    ),
    "ruleSetMixedTip": MessageLookupByLibrary.simpleMessage(
      "ルールセットにドメインと IP 範囲が混在しているため、種類を判別できません",
    ),
    "ruleTarget": MessageLookupByLibrary.simpleMessage("ルールターゲット"),
    "rules": MessageLookupByLibrary.simpleMessage("ルール"),
    "runTime": MessageLookupByLibrary.simpleMessage("稼働時間"),
    "running": MessageLookupByLibrary.simpleMessage("実行中"),
    "runningCore": MessageLookupByLibrary.simpleMessage("実行中のコア"),
    "runtimeConfig": MessageLookupByLibrary.simpleMessage("ランタイム設定"),
    "safeMode": MessageLookupByLibrary.simpleMessage("セーフモード"),
    "safeModeAppTitle": m70,
    "saturation": MessageLookupByLibrary.simpleMessage("彩度"),
    "save": MessageLookupByLibrary.simpleMessage("保存"),
    "saveChanges": MessageLookupByLibrary.simpleMessage("変更を保存しますか？"),
    "search": MessageLookupByLibrary.simpleMessage("検索"),
    "seconds": MessageLookupByLibrary.simpleMessage("秒"),
    "secondsCount": m71,
    "selectAll": MessageLookupByLibrary.simpleMessage("すべて選択"),
    "selected": MessageLookupByLibrary.simpleMessage("選択済み"),
    "server": MessageLookupByLibrary.simpleMessage("サーバー"),
    "serviceCheck": MessageLookupByLibrary.simpleMessage("検査"),
    "serviceFailed": MessageLookupByLibrary.simpleMessage("検出に失敗しました"),
    "serviceStatus": MessageLookupByLibrary.simpleMessage("サービスの状態"),
    "settings": MessageLookupByLibrary.simpleMessage("設定"),
    "shareLinkUnreadable": m72,
    "shareLinksInvalid": MessageLookupByLibrary.simpleMessage(
      "リンクからプロキシを読み取れませんでした。リンクが完全で期限切れでないか確認してから再試行してください。",
    ),
    "show": MessageLookupByLibrary.simpleMessage("表示"),
    "showLess": MessageLookupByLibrary.simpleMessage("折りたたむ"),
    "showMore": MessageLookupByLibrary.simpleMessage("展開"),
    "showNotificationStopAction": MessageLookupByLibrary.simpleMessage(
      "通知に停止ボタンを表示",
    ),
    "showPassword": MessageLookupByLibrary.simpleMessage("パスワードを表示"),
    "silentLaunch": MessageLookupByLibrary.simpleMessage("サイレント起動"),
    "silentLaunchDesc": MessageLookupByLibrary.simpleMessage(
      "サイレント起動ではウィンドウを表示しません。",
    ),
    "singBoxBinaryMissing": MessageLookupByLibrary.simpleMessage(
      "sing-box バイナリが見つかりません",
    ),
    "singBoxDegradationKindChain": MessageLookupByLibrary.simpleMessage("チェーン"),
    "singBoxDegradationKindGroupDropped": MessageLookupByLibrary.simpleMessage(
      "削除されたグループ",
    ),
    "singBoxDegradationKindGroupMember": MessageLookupByLibrary.simpleMessage(
      "グループメンバー",
    ),
    "singBoxDegradationKindGroupNested": MessageLookupByLibrary.simpleMessage(
      "ネストしたグループ",
    ),
    "singBoxDegradationKindGroupType": MessageLookupByLibrary.simpleMessage(
      "グループ種別",
    ),
    "singBoxDegradationKindNodeProtocol": MessageLookupByLibrary.simpleMessage(
      "ノードプロトコル",
    ),
    "singBoxDegradationKindOther": MessageLookupByLibrary.simpleMessage("その他"),
    "singBoxDegradationKindRouting": MessageLookupByLibrary.simpleMessage(
      "ルーティング",
    ),
    "singBoxDegradationReasonChain": MessageLookupByLibrary.simpleMessage(
      "チェーン先が sing-box で利用できないため、チェーンは適用されません。これを有効にするには、mihomo コアに切り替えてください。",
    ),
    "singBoxDegradationReasonChainGroup": MessageLookupByLibrary.simpleMessage(
      "グループレベルの dialer-proxy には sing-box の対応項目がありません。これを有効にするには、mihomo コアに切り替えてください。",
    ),
    "singBoxDegradationReasonGroupCycle": MessageLookupByLibrary.simpleMessage(
      "メンバーが循環参照を形成しています。グループ全体は引き継がれません。メンバー参照を修正して再インポートするか、mihomo コアに切り替えてください。",
    ),
    "singBoxDegradationReasonGroupDropped": MessageLookupByLibrary.simpleMessage(
      "利用可能なメンバーがないため、グループごと削除されました。メンバーノードが使えるか確認して再インポートするか、mihomo コアに切り替えてください。",
    ),
    "singBoxDegradationReasonGroupMember": m73,
    "singBoxDegradationReasonGroupMemberReject":
        MessageLookupByLibrary.simpleMessage(
          "REJECT には sing-box のアウトバウンドがなく、除外されました。これを有効にするには、mihomo コアに切り替えてください。",
        ),
    "singBoxDegradationReasonGroupNested": MessageLookupByLibrary.simpleMessage(
      "メンバーに他のグループが含まれます。ネストしたグループは引き継がれません。ネストしたグループをノードに展開して再インポートするか、mihomo コアに切り替えてください。",
    ),
    "singBoxDegradationReasonGroupType": m74,
    "singBoxDegradationReasonNodeProtocol": m75,
    "singBoxDegradationReasonNodeUnusable": MessageLookupByLibrary.simpleMessage(
      "sing-box に必要な項目（WireGuard のローカルアドレス）が不足しています。WireGuard のローカルアドレスを追加して再インポートしてください。",
    ),
    "singBoxDegradationReasonRouting": m76,
    "singBoxDegradationRoutingItemName": MessageLookupByLibrary.simpleMessage(
      "サブスクリプションの分流ルール",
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
      "すべて sing-box に引き継がれます",
    ),
    "singBoxDegradationsCount": m81,
    "singBoxDegradationsImportSummary": m82,
    "singBoxDegradationsImportTitle": MessageLookupByLibrary.simpleMessage(
      "インポート完了（sing-box 降格あり）",
    ),
    "singBoxDegradationsNative": MessageLookupByLibrary.simpleMessage(
      "sing-box ネイティブ構成：そのまま使用され、変換されないため降格リストはありません",
    ),
    "singBoxDegradationsTitle": MessageLookupByLibrary.simpleMessage(
      "sing-box 降格リスト",
    ),
    "singBoxDegradationsView": MessageLookupByLibrary.simpleMessage("一覧を見る"),
    "singBoxDetailEmptyOrUnknownClash": MessageLookupByLibrary.simpleMessage(
      "設定が空か、認識できる Clash 設定ではありません",
    ),
    "singBoxDetailMihomoStopFailed": MessageLookupByLibrary.simpleMessage(
      "mihomo を停止できなかったため、二つのコアが同時に動かないよう sing-box は起動しませんでした。",
    ),
    "singBoxDetailMihomoStopUnreleased": MessageLookupByLibrary.simpleMessage(
      "mihomo は停止に応答しましたが、実行状態またはポートがまだ解放されていないため、sing-box は起動しませんでした。",
    ),
    "singBoxDetailNativeForMihomo": MessageLookupByLibrary.simpleMessage(
      "この設定は sing-box ネイティブ設定で、mihomo では使用できません。sing-box コアに切り替えてください",
    ),
    "singBoxDetailNativeNoClashApi": MessageLookupByLibrary.simpleMessage(
      "ネイティブ設定に clash_api（experimental.clash_api）が宣言されていないため、Vessel はそのパネルを引き継げません",
    ),
    "singBoxDetailNoUsableOutbound": MessageLookupByLibrary.simpleMessage(
      "sing-box で使用できるアウトバウンドがありません。設定には direct/block のみがあります",
    ),
    "singBoxDetailNoUsableOutboundSummary":
        MessageLookupByLibrary.simpleMessage("使用可能なアウトバウンドがありません"),
    "singBoxDetailPanelUnresponsive": MessageLookupByLibrary.simpleMessage(
      "sing-box は起動しましたが、パネル API が応答しません",
    ),
    "singBoxDetailStartAlreadyRunning": MessageLookupByLibrary.simpleMessage(
      "sing-box はすでに実行中です。",
    ),
    "singBoxDetailStartChannelTimeout": m83,
    "singBoxDetailStartExitedEarly": m84,
    "singBoxDetailStartSlow": m85,
    "singBoxDetailSwitchPortNotReleased": m86,
    "singBoxDownload": MessageLookupByLibrary.simpleMessage("sing-box をダウンロード"),
    "singBoxDownloadChecksumMismatch": MessageLookupByLibrary.simpleMessage(
      "ダウンロードした sing-box のアーカイブはチェックサムが一致せず削除されました。再試行してください。",
    ),
    "singBoxDownloadFailedAllRoutes": m87,
    "singBoxDownloadFailedGeneric": MessageLookupByLibrary.simpleMessage(
      "sing-box のダウンロードに失敗しました。ネットワークを確認して再試行してください。",
    ),
    "singBoxDownloadFailedHttp": m88,
    "singBoxDownloadHint": MessageLookupByLibrary.simpleMessage(
      "sing-box は同梱されていません。ピン留めされた公式ビルド（約 33 MB）をアプリのデータフォルダーにダウンロードできます。アプリを更新しても残ります。tools/singbox/README.md の手順で sing-box.exe を手動配置することもできます。",
    ),
    "singBoxDownloadNoBinaryInArchive": MessageLookupByLibrary.simpleMessage(
      "ダウンロードした sing-box のアーカイブに使用可能な sing-box.exe が含まれていません。再度ダウンロードしてください。それでも失敗する場合は、ダウンロード説明に従って sing-box.exe を手動で配置してください。",
    ),
    "singBoxDownloadRetry": MessageLookupByLibrary.simpleMessage("ダウンロードを再試行"),
    "singBoxDownloadRouteAppProxy": MessageLookupByLibrary.simpleMessage(
      "コアプロキシ",
    ),
    "singBoxDownloadRouteDirect": MessageLookupByLibrary.simpleMessage("直接接続"),
    "singBoxDownloadRouteSystemProxy": MessageLookupByLibrary.simpleMessage(
      "システムプロキシ",
    ),
    "singBoxDownloadTimeout": MessageLookupByLibrary.simpleMessage(
      "sing-box のダウンロードがタイムアウトしました。ネットワークを確認して再試行してください。",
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
      "設定は有効な JSON ではなく、sing-box ネイティブ設定として使用できません。設定を修正して再インポートするか、mihomo コアに切り替えてください。",
    ),
    "singBoxNativeMissingOutbounds": MessageLookupByLibrary.simpleMessage(
      "設定に outbounds がないため、sing-box ネイティブ設定として使用できません。outbounds を追加して再インポートするか、mihomo コアに切り替えてください。",
    ),
    "singBoxNativeTopNotObject": MessageLookupByLibrary.simpleMessage(
      "設定のトップレベルが JSON オブジェクトではないため、sing-box ネイティブ設定として使用できません。トップレベルを JSON オブジェクトにして再インポートするか、mihomo コアに切り替えてください。",
    ),
    "singBoxPanelUnavailable": MessageLookupByLibrary.simpleMessage(
      "sing-box パネルを利用できません",
    ),
    "singBoxPortBusyLeftover": m100,
    "singBoxPortBusyNamedProgram": m101,
    "singBoxPortBusyOwnMihomo": m102,
    "singBoxPortBusyUnknown": m103,
    "singBoxPortBusyUnknownProgram": m104,
    "singBoxStatusCrashNextStep": MessageLookupByLibrary.simpleMessage(
      "再接続してください。繰り返す場合はログを確認するか、mihomo コアに切り替えてください。",
    ),
    "singBoxStatusCrashNoLog": MessageLookupByLibrary.simpleMessage("ログ出力なし"),
    "singBoxStatusCrashed": m105,
    "singBoxStatusRunningNativeProxy": m106,
    "singBoxStatusRunningNativeTun": m107,
    "singBoxStatusRunningRenderedProxy": m108,
    "singBoxStatusRunningRenderedTun": m109,
    "singBoxStatusRunningSystemProxy": m110,
    "singBoxStatusRunningTun": MessageLookupByLibrary.simpleMessage(
      "sing-box 実行中（Android TUN）",
    ),
    "singBoxStatusUntranslatedSuffix": m111,
    "singBoxStopUnconfirmed": MessageLookupByLibrary.simpleMessage(
      "sing-box が停止を確認できず、まだ動作しています。もう一度切断をタップして再試行してください。",
    ),
    "singleAdd": MessageLookupByLibrary.simpleMessage("個別追加"),
    "singleImport": MessageLookupByLibrary.simpleMessage("個別インポート"),
    "singleValueTip": m112,
    "skipCertVerify": MessageLookupByLibrary.simpleMessage("証明書の検証をスキップ"),
    "skipDomain": MessageLookupByLibrary.simpleMessage("スキップするドメイン"),
    "skipDstAddress": MessageLookupByLibrary.simpleMessage("スキップする宛先アドレス"),
    "skipSrcAddress": MessageLookupByLibrary.simpleMessage("スキップする送信元アドレス"),
    "sliders": MessageLookupByLibrary.simpleMessage("スライダ"),
    "sniffer": MessageLookupByLibrary.simpleMessage("スニッファー"),
    "sort": MessageLookupByLibrary.simpleMessage("並べ替え"),
    "source": MessageLookupByLibrary.simpleMessage("ソース"),
    "specialProxy": MessageLookupByLibrary.simpleMessage("特殊プロキシ"),
    "specialRules": MessageLookupByLibrary.simpleMessage("特殊ルール"),
    "speedStatistics": MessageLookupByLibrary.simpleMessage("速度統計"),
    "speedTest": MessageLookupByLibrary.simpleMessage("速度測定"),
    "speedTestReading": m113,
    "speedTestTrafficNotice": MessageLookupByLibrary.simpleMessage(
      "速度測定ではこのノード経由で約 20–100 MB をダウンロードします。モバイル回線ではデータ通信量にご注意ください。",
    ),
    "speedTestUnavailableUnderSingBox": MessageLookupByLibrary.simpleMessage(
      "sing-box コアでは速度測定を利用できません",
    ),
    "speedTestUnmeasurable": MessageLookupByLibrary.simpleMessage("測定不可"),
    "speedTesting": MessageLookupByLibrary.simpleMessage("測定中…"),
    "splitStrategy": MessageLookupByLibrary.simpleMessage("振り分け戦略"),
    "splitStrategyNotEmpty": MessageLookupByLibrary.simpleMessage(
      "振り分け戦略は空にできません",
    ),
    "ssidsEmpty": MessageLookupByLibrary.simpleMessage("SSIDが空です"),
    "stackMode": MessageLookupByLibrary.simpleMessage("スタックモード"),
    "stackTrace": MessageLookupByLibrary.simpleMessage("スタックトレース"),
    "standard": MessageLookupByLibrary.simpleMessage("標準"),
    "start": MessageLookupByLibrary.simpleMessage("開始"),
    "startVpn": MessageLookupByLibrary.simpleMessage("VPNを起動しています…"),
    "startupAndBackground": MessageLookupByLibrary.simpleMessage("起動とバックグラウンド"),
    "status": MessageLookupByLibrary.simpleMessage("状態"),
    "statusDesc": MessageLookupByLibrary.simpleMessage(
      "DNS を無効にすると、システム DNS を使用します。",
    ),
    "stop": MessageLookupByLibrary.simpleMessage("停止"),
    "stopVpn": MessageLookupByLibrary.simpleMessage("VPNを停止しています…"),
    "strategy": MessageLookupByLibrary.simpleMessage("戦略"),
    "strictRoute": MessageLookupByLibrary.simpleMessage("厳格なルーティング"),
    "strictRouteDesc": MessageLookupByLibrary.simpleMessage(
      "厳格なルーティングは DNS などの通信が TUN を迂回するのを防ぎます。IPv6 がオフの場合、この端末の IPv6 通信は遮断されます。",
    ),
    "style": MessageLookupByLibrary.simpleMessage("スタイル"),
    "submit": MessageLookupByLibrary.simpleMessage("送信"),
    "subscriptionInfo": MessageLookupByLibrary.simpleMessage("サブスクリプション情報"),
    "subscriptions": MessageLookupByLibrary.simpleMessage("サブスクリプション"),
    "sudoPasswordTitle": MessageLookupByLibrary.simpleMessage("sudo のパスワードを入力"),
    "suspended": MessageLookupByLibrary.simpleMessage("一時停止中…"),
    "sync": MessageLookupByLibrary.simpleMessage("同期"),
    "system": MessageLookupByLibrary.simpleMessage("システム"),
    "systemApp": MessageLookupByLibrary.simpleMessage("システムアプリ"),
    "systemProxy": MessageLookupByLibrary.simpleMessage("システムプロキシ"),
    "tapToAuthorize": MessageLookupByLibrary.simpleMessage("タップして許可"),
    "target": MessageLookupByLibrary.simpleMessage("宛先"),
    "tcpConcurrent": MessageLookupByLibrary.simpleMessage("TCP同時接続"),
    "testUrl": MessageLookupByLibrary.simpleMessage("テストURL"),
    "testUrlApplyNote": MessageLookupByLibrary.simpleMessage(
      "ここの変更は、次に構成が適用されるかアプリが起動したときにコアへ届きます。",
    ),
    "textScale": MessageLookupByLibrary.simpleMessage("テキストの拡大縮小"),
    "textScalePreview": MessageLookupByLibrary.simpleMessage(
      "アプリ内の文字はこの大きさで表示されます",
    ),
    "theme": MessageLookupByLibrary.simpleMessage("テーマ"),
    "themeMode": MessageLookupByLibrary.simpleMessage("テーマモード"),
    "tight": MessageLookupByLibrary.simpleMessage("コンパクト"),
    "time": MessageLookupByLibrary.simpleMessage("時刻"),
    "timeout": MessageLookupByLibrary.simpleMessage("タイムアウト"),
    "tip": MessageLookupByLibrary.simpleMessage("ヒント"),
    "toggle": MessageLookupByLibrary.simpleMessage("切り替え"),
    "tolerance": MessageLookupByLibrary.simpleMessage("許容値"),
    "tools": MessageLookupByLibrary.simpleMessage("ツール"),
    "torch": MessageLookupByLibrary.simpleMessage("ライト"),
    "total": MessageLookupByLibrary.simpleMessage("合計"),
    "totalTraffic": MessageLookupByLibrary.simpleMessage("合計トラフィック"),
    "traffic": MessageLookupByLibrary.simpleMessage("通信量"),
    "trafficUsage": MessageLookupByLibrary.simpleMessage("トラフィック統計"),
    "transport": MessageLookupByLibrary.simpleMessage("トランスポート"),
    "tun": MessageLookupByLibrary.simpleMessage("TUN"),
    "tunAuthorizationFailed": MessageLookupByLibrary.simpleMessage(
      "TUN の権限を取得できなかったため、オフにしました。管理者としてアプリを開き直してから、TUN を再度オンにしてください。",
    ),
    "tunDesc": MessageLookupByLibrary.simpleMessage("TUN は管理者モードでのみ有効です。"),
    "tunOverrideDesc": MessageLookupByLibrary.simpleMessage(
      "ここで追加した項目は、すべてのプロファイルの TUN 設定を上書きします。追加していない項目はプロファイル自身の設定のままです。カスタムプロファイル自身が追加した項目が優先されます。",
    ),
    "turnOff": MessageLookupByLibrary.simpleMessage("オフにする"),
    "turnOn": MessageLookupByLibrary.simpleMessage("オンにする"),
    "udpRelayMode": MessageLookupByLibrary.simpleMessage("UDP リレーモード"),
    "udpTimeout": MessageLookupByLibrary.simpleMessage("UDP タイムアウト"),
    "udpTimeoutDesc": MessageLookupByLibrary.simpleMessage(
      "UDP タイムアウトは秒単位で、gvisor・system・mixed スタックでのみ有効です。",
    ),
    "unavailableUnderSingBox": MessageLookupByLibrary.simpleMessage(
      "sing-box では利用できません",
    ),
    "undo": MessageLookupByLibrary.simpleMessage("元に戻す"),
    "unifiedDelay": MessageLookupByLibrary.simpleMessage("統一遅延"),
    "universalImportAndroidNote": MessageLookupByLibrary.simpleMessage(
      "Android では sing-box VPN ランタイムが引き継ぎます。",
    ),
    "universalImportConfirm": MessageLookupByLibrary.simpleMessage("インポートを確認"),
    "universalImportConfirmHint": MessageLookupByLibrary.simpleMessage(
      "解析が成功したら、ここでインポートを確認できます。",
    ),
    "universalImportDefaultLabel": MessageLookupByLibrary.simpleMessage(
      "Vessel インポート",
    ),
    "universalImportDetected": m114,
    "universalImportDownloadFailed": m115,
    "universalImportDownloadParse": MessageLookupByLibrary.simpleMessage(
      "ダウンロードして解析",
    ),
    "universalImportExportCancelled": MessageLookupByLibrary.simpleMessage(
      "エクスポートをキャンセルしました。",
    ),
    "universalImportExportFailed": m116,
    "universalImportExportSaved": m117,
    "universalImportExportSingBox": MessageLookupByLibrary.simpleMessage(
      "sing-box 設定をエクスポート",
    ),
    "universalImportFailed": m118,
    "universalImportFileReadFailed": m119,
    "universalImportFromFile": MessageLookupByLibrary.simpleMessage(
      "ファイルからインポート",
    ),
    "universalImportFromFileDesc": MessageLookupByLibrary.simpleMessage(
      "Clash YAML / sing-box JSON / リンクテキスト",
    ),
    "universalImportFromPaste": MessageLookupByLibrary.simpleMessage(
      "貼り付けたテキストを解析",
    ),
    "universalImportFromPasteDesc": MessageLookupByLibrary.simpleMessage(
      "内容を貼り付けて「テキストを解析」をタップ",
    ),
    "universalImportFromUrl": MessageLookupByLibrary.simpleMessage(
      "サブスクリプションURLからインポート",
    ),
    "universalImportFromUrlDesc": MessageLookupByLibrary.simpleMessage(
      "Clash / sing-box / 共有リンクに対応",
    ),
    "universalImportListSeparator": MessageLookupByLibrary.simpleMessage("、"),
    "universalImportNameLabel": MessageLookupByLibrary.simpleMessage("プロファイル名"),
    "universalImportNativeNote": MessageLookupByLibrary.simpleMessage(
      "；ネイティブ設定は変換せずそのまま保存され、ルーティングテンプレートは適用されません",
    ),
    "universalImportNoNodes": MessageLookupByLibrary.simpleMessage(
      "ノードを解析できませんでした。内容の形式を確認してください。",
    ),
    "universalImportNoNodesToImport": MessageLookupByLibrary.simpleMessage(
      "インポートできるノードがありません。",
    ),
    "universalImportParseFailed": m120,
    "universalImportParseText": MessageLookupByLibrary.simpleMessage("テキストを解析"),
    "universalImportPasteHint": MessageLookupByLibrary.simpleMessage(
      "設定テキストを貼り付け…",
    ),
    "universalImportPickFile": MessageLookupByLibrary.simpleMessage("ファイルを選択"),
    "universalImportPreviewTitle": MessageLookupByLibrary.simpleMessage("解析結果"),
    "universalImportSkippedSuffix": m121,
    "universalImportSubtitle": MessageLookupByLibrary.simpleMessage(
      "Clash / sing-box / 共有リンク / サブスクリプションを一括インポート",
    ),
    "universalImportTemplateLabel": MessageLookupByLibrary.simpleMessage(
      "ルーティングテンプレート",
    ),
    "universalImportTitle": MessageLookupByLibrary.simpleMessage("一括インポート"),
    "universalImportUnsupportedSuffix": m122,
    "universalImportUntranslatedSuffix": m123,
    "universalImportUrlEmpty": MessageLookupByLibrary.simpleMessage(
      "先にサブスクリプションURLを入力してください。",
    ),
    "unknown": MessageLookupByLibrary.simpleMessage("不明"),
    "unknownNetworkError": MessageLookupByLibrary.simpleMessage(
      "不明なネットワークエラー。ネットワーク接続を確認して再試行してください。それでも失敗する場合はログを確認してください。",
    ),
    "unmaximize": MessageLookupByLibrary.simpleMessage("元に戻す"),
    "unnamed": MessageLookupByLibrary.simpleMessage("名称未設定"),
    "unpinWindow": MessageLookupByLibrary.simpleMessage("固定を解除"),
    "update": MessageLookupByLibrary.simpleMessage("更新"),
    "upload": MessageLookupByLibrary.simpleMessage("アップロード"),
    "url": MessageLookupByLibrary.simpleMessage("URL"),
    "urlTip": m124,
    "useHosts": MessageLookupByLibrary.simpleMessage("Hostsを使用"),
    "useSystemHosts": MessageLookupByLibrary.simpleMessage("システムのHostsを使用"),
    "usedTraffic": MessageLookupByLibrary.simpleMessage("使用済みトラフィック"),
    "username": MessageLookupByLibrary.simpleMessage("ユーザー名"),
    "value": MessageLookupByLibrary.simpleMessage("値"),
    "view": MessageLookupByLibrary.simpleMessage("表示"),
    "vpnConfigChangeDetected": MessageLookupByLibrary.simpleMessage(
      "VPN関連の設定変更を検出しました",
    ),
    "vpnEnableDesc": MessageLookupByLibrary.simpleMessage(
      "VPN は VpnService でシステムの全トラフィックを自動的にルーティングします。",
    ),
    "vpnIpv6": MessageLookupByLibrary.simpleMessage("VPN IPv6"),
    "whitelistMode": MessageLookupByLibrary.simpleMessage("ホワイトリストモード"),
    "writeToSystem": MessageLookupByLibrary.simpleMessage("システムに書き込む"),
    "yearsAgo": m125,
    "yearsAgoShort": m126,
    "zhCN": MessageLookupByLibrary.simpleMessage("簡体字中国語"),
  };
}
