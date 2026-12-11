// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class AppLocalizations {
  AppLocalizations();

  static AppLocalizations? _current;

  static AppLocalizations get current {
    assert(
      _current != null,
      'No instance of AppLocalizations was loaded. Try to initialize the AppLocalizations delegate before accessing AppLocalizations.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<AppLocalizations> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = AppLocalizations();
      AppLocalizations._current = instance;

      return instance;
    });
  }

  static AppLocalizations of(BuildContext context) {
    final instance = AppLocalizations.maybeOf(context);
    assert(
      instance != null,
      'No instance of AppLocalizations present in the widget tree. Did you add AppLocalizations.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static AppLocalizations? maybeOf(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  /// `Rule`
  String get rule {
    return Intl.message('Rule', name: 'rule', desc: '', args: []);
  }

  /// `Rules`
  String get rules {
    return Intl.message('Rules', name: 'rules', desc: '', args: []);
  }

  /// `Global`
  String get global {
    return Intl.message('Global', name: 'global', desc: '', args: []);
  }

  /// `Direct`
  String get direct {
    return Intl.message('Direct', name: 'direct', desc: '', args: []);
  }

  /// `Dashboard`
  String get dashboard {
    return Intl.message('Dashboard', name: 'dashboard', desc: '', args: []);
  }

  /// `Proxies`
  String get proxies {
    return Intl.message('Proxies', name: 'proxies', desc: '', args: []);
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `Profiles`
  String get profiles {
    return Intl.message('Profiles', name: 'profiles', desc: '', args: []);
  }

  /// `Tools`
  String get tools {
    return Intl.message('Tools', name: 'tools', desc: '', args: []);
  }

  /// `Logs`
  String get logs {
    return Intl.message('Logs', name: 'logs', desc: '', args: []);
  }

  /// `Resources`
  String get resources {
    return Intl.message('Resources', name: 'resources', desc: '', args: []);
  }

  /// `Traffic usage`
  String get trafficUsage {
    return Intl.message(
      'Traffic usage',
      name: 'trafficUsage',
      desc: '',
      args: [],
    );
  }

  /// `Network speed`
  String get networkSpeed {
    return Intl.message(
      'Network speed',
      name: 'networkSpeed',
      desc: '',
      args: [],
    );
  }

  /// `Service status`
  String get serviceStatus {
    return Intl.message(
      'Service status',
      name: 'serviceStatus',
      desc: '',
      args: [],
    );
  }

  /// `Check failed`
  String get serviceFailed {
    return Intl.message(
      'Check failed',
      name: 'serviceFailed',
      desc: '',
      args: [],
    );
  }

  /// `Check`
  String get serviceCheck {
    return Intl.message('Check', name: 'serviceCheck', desc: '', args: []);
  }

  /// `Upload`
  String get upload {
    return Intl.message('Upload', name: 'upload', desc: '', args: []);
  }

  /// `Download`
  String get download {
    return Intl.message('Download', name: 'download', desc: '', args: []);
  }

  /// `Used traffic`
  String get usedTraffic {
    return Intl.message(
      'Used traffic',
      name: 'usedTraffic',
      desc: '',
      args: [],
    );
  }

  /// `Total traffic`
  String get totalTraffic {
    return Intl.message(
      'Total traffic',
      name: 'totalTraffic',
      desc: '',
      args: [],
    );
  }

  /// `Expiration time`
  String get expireTime {
    return Intl.message(
      'Expiration time',
      name: 'expireTime',
      desc: '',
      args: [],
    );
  }

  /// `Add a profile to get started`
  String get nullProfileDesc {
    return Intl.message(
      'Add a profile to get started',
      name: 'nullProfileDesc',
      desc: '',
      args: [],
    );
  }

  /// `Settings`
  String get settings {
    return Intl.message('Settings', name: 'settings', desc: '', args: []);
  }

  /// `Language`
  String get language {
    return Intl.message('Language', name: 'language', desc: '', args: []);
  }

  /// `Default`
  String get defaultText {
    return Intl.message('Default', name: 'defaultText', desc: '', args: []);
  }

  /// `More`
  String get more {
    return Intl.message('More', name: 'more', desc: '', args: []);
  }

  /// `Other`
  String get other {
    return Intl.message('Other', name: 'other', desc: '', args: []);
  }

  /// `About`
  String get about {
    return Intl.message('About', name: 'about', desc: '', args: []);
  }

  /// `English`
  String get en {
    return Intl.message('English', name: 'en', desc: '', args: []);
  }

  /// `Spanish`
  String get es {
    return Intl.message('Spanish', name: 'es', desc: '', args: []);
  }

  /// `French`
  String get fr {
    return Intl.message('French', name: 'fr', desc: '', args: []);
  }

  /// `Japanese`
  String get ja {
    return Intl.message('Japanese', name: 'ja', desc: '', args: []);
  }

  /// `Korean`
  String get ko {
    return Intl.message('Korean', name: 'ko', desc: '', args: []);
  }

  /// `Russian`
  String get ru {
    return Intl.message('Russian', name: 'ru', desc: '', args: []);
  }

  /// `Simplified Chinese`
  String get zhCN {
    return Intl.message('Simplified Chinese', name: 'zhCN', desc: '', args: []);
  }

  /// `Theme`
  String get theme {
    return Intl.message('Theme', name: 'theme', desc: '', args: []);
  }

  /// `Runtime config`
  String get runtimeConfig {
    return Intl.message(
      'Runtime config',
      name: 'runtimeConfig',
      desc: '',
      args: [],
    );
  }

  /// `Allow LAN`
  String get allowLan {
    return Intl.message('Allow LAN', name: 'allowLan', desc: '', args: []);
  }

  /// `TUN`
  String get tun {
    return Intl.message('TUN', name: 'tun', desc: '', args: []);
  }

  /// `TUN works only in administrator mode.`
  String get tunDesc {
    return Intl.message(
      'TUN works only in administrator mode.',
      name: 'tunDesc',
      desc: '',
      args: [],
    );
  }

  /// `Minimize on exit`
  String get minimizeOnExit {
    return Intl.message(
      'Minimize on exit',
      name: 'minimizeOnExit',
      desc: '',
      args: [],
    );
  }

  /// `Auto launch`
  String get autoLaunch {
    return Intl.message('Auto launch', name: 'autoLaunch', desc: '', args: []);
  }

  /// `Silent launch`
  String get silentLaunch {
    return Intl.message(
      'Silent launch',
      name: 'silentLaunch',
      desc: '',
      args: [],
    );
  }

  /// `Silent launch starts without showing the window.`
  String get silentLaunchDesc {
    return Intl.message(
      'Silent launch starts without showing the window.',
      name: 'silentLaunchDesc',
      desc: '',
      args: [],
    );
  }

  /// `Auto run`
  String get autoRun {
    return Intl.message('Auto run', name: 'autoRun', desc: '', args: []);
  }

  /// `Auto run starts the proxy when the app opens.`
  String get autoRunDesc {
    return Intl.message(
      'Auto run starts the proxy when the app opens.',
      name: 'autoRunDesc',
      desc: '',
      args: [],
    );
  }

  /// `Logcat`
  String get logcat {
    return Intl.message('Logcat', name: 'logcat', desc: '', args: []);
  }

  /// `Turning off Logcat hides the logs entry.`
  String get logcatDesc {
    return Intl.message(
      'Turning off Logcat hides the logs entry.',
      name: 'logcatDesc',
      desc: '',
      args: [],
    );
  }

  /// `Auto check for updates`
  String get autoCheckUpdate {
    return Intl.message(
      'Auto check for updates',
      name: 'autoCheckUpdate',
      desc: '',
      args: [],
    );
  }

  /// `Verify TLS certificates`
  String get checkCertificate {
    return Intl.message(
      'Verify TLS certificates',
      name: 'checkCertificate',
      desc: '',
      args: [],
    );
  }

  /// `With TLS verification off, subscriptions and backups are open to man-in-the-middle attacks.`
  String get checkCertificateDesc {
    return Intl.message(
      'With TLS verification off, subscriptions and backups are open to man-in-the-middle attacks.',
      name: 'checkCertificateDesc',
      desc: '',
      args: [],
    );
  }

  /// `Access control`
  String get accessControl {
    return Intl.message(
      'Access control',
      name: 'accessControl',
      desc: '',
      args: [],
    );
  }

  /// `Edit`
  String get edit {
    return Intl.message('Edit', name: 'edit', desc: '', args: []);
  }

  /// `Confirm`
  String get confirm {
    return Intl.message('Confirm', name: 'confirm', desc: '', args: []);
  }

  /// `Update`
  String get update {
    return Intl.message('Update', name: 'update', desc: '', args: []);
  }

  /// `Add`
  String get add {
    return Intl.message('Add', name: 'add', desc: '', args: []);
  }

  /// `Save`
  String get save {
    return Intl.message('Save', name: 'save', desc: '', args: []);
  }

  /// `Delete`
  String get delete {
    return Intl.message('Delete', name: 'delete', desc: '', args: []);
  }

  /// `seconds`
  String get seconds {
    return Intl.message('seconds', name: 'seconds', desc: '', args: []);
  }

  /// `QR code`
  String get qrcode {
    return Intl.message('QR code', name: 'qrcode', desc: '', args: []);
  }

  /// `Scan a QR code to obtain a profile`
  String get qrcodeDesc {
    return Intl.message(
      'Scan a QR code to obtain a profile',
      name: 'qrcodeDesc',
      desc: '',
      args: [],
    );
  }

  /// `URL`
  String get url {
    return Intl.message('URL', name: 'url', desc: '', args: []);
  }

  /// `Link`
  String get link {
    return Intl.message('Link', name: 'link', desc: '', args: []);
  }

  /// `Obtain a profile from a subscription link or a proxy share link`
  String get linkDesc {
    return Intl.message(
      'Obtain a profile from a subscription link or a proxy share link',
      name: 'linkDesc',
      desc: '',
      args: [],
    );
  }

  /// `File`
  String get file {
    return Intl.message('File', name: 'file', desc: '', args: []);
  }

  /// `Upload a profile file directly`
  String get fileDesc {
    return Intl.message(
      'Upload a profile file directly',
      name: 'fileDesc',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get name {
    return Intl.message('Name', name: 'name', desc: '', args: []);
  }

  /// `Please enter the profile name`
  String get profileNameNullValidationDesc {
    return Intl.message(
      'Please enter the profile name',
      name: 'profileNameNullValidationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Rename`
  String get rename {
    return Intl.message('Rename', name: 'rename', desc: '', args: []);
  }

  /// `Please enter the profile URL`
  String get profileUrlNullValidationDesc {
    return Intl.message(
      'Please enter the profile URL',
      name: 'profileUrlNullValidationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid profile URL. For example https://example.com/subscription. Please check the link is complete and try again.`
  String get profileUrlInvalidValidationDesc {
    return Intl.message(
      'Please enter a valid profile URL. For example https://example.com/subscription. Please check the link is complete and try again.',
      name: 'profileUrlInvalidValidationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Auto update`
  String get autoUpdate {
    return Intl.message('Auto update', name: 'autoUpdate', desc: '', args: []);
  }

  /// `Auto-update interval`
  String get autoUpdateInterval {
    return Intl.message(
      'Auto-update interval',
      name: 'autoUpdateInterval',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the auto-update interval`
  String get profileAutoUpdateIntervalNullValidationDesc {
    return Intl.message(
      'Please enter the auto-update interval',
      name: 'profileAutoUpdateIntervalNullValidationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid interval. Please enter a number of minutes greater than 0, for example 60.`
  String get profileAutoUpdateIntervalInvalidValidationDesc {
    return Intl.message(
      'Please enter a valid interval. Please enter a number of minutes greater than 0, for example 60.',
      name: 'profileAutoUpdateIntervalInvalidValidationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Theme mode`
  String get themeMode {
    return Intl.message('Theme mode', name: 'themeMode', desc: '', args: []);
  }

  /// `Auto`
  String get auto {
    return Intl.message('Auto', name: 'auto', desc: '', args: []);
  }

  /// `Light`
  String get light {
    return Intl.message('Light', name: 'light', desc: '', args: []);
  }

  /// `Dark`
  String get dark {
    return Intl.message('Dark', name: 'dark', desc: '', args: []);
  }

  /// `Import from link`
  String get importFromLink {
    return Intl.message(
      'Import from link',
      name: 'importFromLink',
      desc: '',
      args: [],
    );
  }

  /// `Submit`
  String get submit {
    return Intl.message('Submit', name: 'submit', desc: '', args: []);
  }

  /// `Do you want to create a profile from {url}?`
  String createProfileFromUrlTip(Object url) {
    return Intl.message(
      'Do you want to create a profile from $url?',
      name: 'createProfileFromUrlTip',
      desc: '',
      args: [url],
    );
  }

  /// `Create`
  String get create {
    return Intl.message('Create', name: 'create', desc: '', args: []);
  }

  /// `Please upload a valid QR code`
  String get pleaseUploadValidQrcode {
    return Intl.message(
      'Please upload a valid QR code',
      name: 'pleaseUploadValidQrcode',
      desc: '',
      args: [],
    );
  }

  /// `Blacklist mode`
  String get blacklistMode {
    return Intl.message(
      'Blacklist mode',
      name: 'blacklistMode',
      desc: '',
      args: [],
    );
  }

  /// `Whitelist mode`
  String get whitelistMode {
    return Intl.message(
      'Whitelist mode',
      name: 'whitelistMode',
      desc: '',
      args: [],
    );
  }

  /// `Select all`
  String get selectAll {
    return Intl.message('Select all', name: 'selectAll', desc: '', args: []);
  }

  /// `Deselect all`
  String get cancelSelectAll {
    return Intl.message(
      'Deselect all',
      name: 'cancelSelectAll',
      desc: '',
      args: [],
    );
  }

  /// `App access control`
  String get appAccessControl {
    return Intl.message(
      'App access control',
      name: 'appAccessControl',
      desc: '',
      args: [],
    );
  }

  /// `Only selected apps go through the VPN`
  String get accessControlAllowDesc {
    return Intl.message(
      'Only selected apps go through the VPN',
      name: 'accessControlAllowDesc',
      desc: '',
      args: [],
    );
  }

  /// `Selected apps are excluded from the VPN`
  String get accessControlNotAllowDesc {
    return Intl.message(
      'Selected apps are excluded from the VPN',
      name: 'accessControlNotAllowDesc',
      desc: '',
      args: [],
    );
  }

  /// `App access control is disabled`
  String get accessControlDisabledDesc {
    return Intl.message(
      'App access control is disabled',
      name: 'accessControlDisabledDesc',
      desc: '',
      args: [],
    );
  }

  /// `Selected`
  String get selected {
    return Intl.message('Selected', name: 'selected', desc: '', args: []);
  }

  /// `Log level`
  String get logLevel {
    return Intl.message('Log level', name: 'logLevel', desc: '', args: []);
  }

  /// `Show`
  String get show {
    return Intl.message('Show', name: 'show', desc: '', args: []);
  }

  /// `Exit`
  String get exit {
    return Intl.message('Exit', name: 'exit', desc: '', args: []);
  }

  /// `System proxy`
  String get systemProxy {
    return Intl.message(
      'System proxy',
      name: 'systemProxy',
      desc: '',
      args: [],
    );
  }

  /// `Safe mode`
  String get safeMode {
    return Intl.message('Safe mode', name: 'safeMode', desc: '', args: []);
  }

  /// `{appName} (Safe mode)`
  String safeModeAppTitle(Object appName) {
    return Intl.message(
      '$appName (Safe mode)',
      name: 'safeModeAppTitle',
      desc: '',
      args: [appName],
    );
  }

  /// `Project`
  String get project {
    return Intl.message('Project', name: 'project', desc: '', args: []);
  }

  /// `Core`
  String get core {
    return Intl.message('Core', name: 'core', desc: '', args: []);
  }

  /// `A multi-platform proxy client based on ClashMeta, simple and easy to use, open-source and ad-free.`
  String get desc {
    return Intl.message(
      'A multi-platform proxy client based on ClashMeta, simple and easy to use, open-source and ad-free.',
      name: 'desc',
      desc: '',
      args: [],
    );
  }

  /// `Starting VPN…`
  String get startVpn {
    return Intl.message('Starting VPN…', name: 'startVpn', desc: '', args: []);
  }

  /// `Stopping VPN…`
  String get stopVpn {
    return Intl.message('Stopping VPN…', name: 'stopVpn', desc: '', args: []);
  }

  /// `Local network permission denied: using the gvisor stack, LAN is unreachable.`
  String get localNetworkDeniedTip {
    return Intl.message(
      'Local network permission denied: using the gvisor stack, LAN is unreachable.',
      name: 'localNetworkDeniedTip',
      desc: '',
      args: [],
    );
  }

  /// `The current proxy group cannot be selected`
  String get notSelectedTip {
    return Intl.message(
      'The current proxy group cannot be selected',
      name: 'notSelectedTip',
      desc: '',
      args: [],
    );
  }

  /// `Failed to switch proxy; the previous selection has been restored. Please make sure the core is running, then try again.`
  String get changeProxyFailedTip {
    return Intl.message(
      'Failed to switch proxy; the previous selection has been restored. Please make sure the core is running, then try again.',
      name: 'changeProxyFailedTip',
      desc: '',
      args: [],
    );
  }

  /// `Failed to save the change; it has been rolled back. Please try again later. If it keeps happening, restart the app and try again.`
  String get databaseWriteFailedTip {
    return Intl.message(
      'Failed to save the change; it has been rolled back. Please try again later. If it keeps happening, restart the app and try again.',
      name: 'databaseWriteFailedTip',
      desc: '',
      args: [],
    );
  }

  /// `Tip`
  String get tip {
    return Intl.message('Tip', name: 'tip', desc: '', args: []);
  }

  /// `Account`
  String get account {
    return Intl.message('Account', name: 'account', desc: '', args: []);
  }

  /// `Backup`
  String get backup {
    return Intl.message('Backup', name: 'backup', desc: '', args: []);
  }

  /// `Backup successful`
  String get backupSuccess {
    return Intl.message(
      'Backup successful',
      name: 'backupSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Address`
  String get address {
    return Intl.message('Address', name: 'address', desc: '', args: []);
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Check for updates`
  String get checkUpdate {
    return Intl.message(
      'Check for updates',
      name: 'checkUpdate',
      desc: '',
      args: [],
    );
  }

  /// `New version found`
  String get discoverNewVersion {
    return Intl.message(
      'New version found',
      name: 'discoverNewVersion',
      desc: '',
      args: [],
    );
  }

  /// `The app is already up to date`
  String get checkUpdateError {
    return Intl.message(
      'The app is already up to date',
      name: 'checkUpdateError',
      desc: '',
      args: [],
    );
  }

  /// `Could not reach GitHub to check for updates. Check your connection and try again.`
  String get checkUpdateFailedTip {
    return Intl.message(
      'Could not reach GitHub to check for updates. Check your connection and try again.',
      name: 'checkUpdateFailedTip',
      desc: '',
      args: [],
    );
  }

  /// `Download`
  String get goDownload {
    return Intl.message('Download', name: 'goDownload', desc: '', args: []);
  }

  /// `Unknown`
  String get unknown {
    return Intl.message('Unknown', name: 'unknown', desc: '', args: []);
  }

  /// `Region`
  String get country {
    return Intl.message('Region', name: 'country', desc: '', args: []);
  }

  /// `Search`
  String get search {
    return Intl.message('Search', name: 'search', desc: '', args: []);
  }

  /// `Allow apps to bypass VPN`
  String get allowBypass {
    return Intl.message(
      'Allow apps to bypass VPN',
      name: 'allowBypass',
      desc: '',
      args: [],
    );
  }

  /// `External controller`
  String get externalController {
    return Intl.message(
      'External controller',
      name: 'externalController',
      desc: '',
      args: [],
    );
  }

  /// `The external controller lets you control the core on port 9090.`
  String get externalControllerDesc {
    return Intl.message(
      'The external controller lets you control the core on port 9090.',
      name: 'externalControllerDesc',
      desc: '',
      args: [],
    );
  }

  /// `mihomo only`
  String get mihomoOnly {
    return Intl.message('mihomo only', name: 'mihomoOnly', desc: '', args: []);
  }

  /// `Applies only while the core is mihomo.`
  String get mihomoOnlyNote {
    return Intl.message(
      'Applies only while the core is mihomo.',
      name: 'mihomoOnlyNote',
      desc: '',
      args: [],
    );
  }

  /// `External controller secret`
  String get externalControllerSecret {
    return Intl.message(
      'External controller secret',
      name: 'externalControllerSecret',
      desc: '',
      args: [],
    );
  }

  /// `IPv6 traffic is received only while IPv6 is on.`
  String get ipv6Desc {
    return Intl.message(
      'IPv6 traffic is received only while IPv6 is on.',
      name: 'ipv6Desc',
      desc: '',
      args: [],
    );
  }

  /// `Core IPv6`
  String get coreIpv6 {
    return Intl.message('Core IPv6', name: 'coreIpv6', desc: '', args: []);
  }

  /// `VPN IPv6`
  String get vpnIpv6 {
    return Intl.message('VPN IPv6', name: 'vpnIpv6', desc: '', args: []);
  }

  /// `App`
  String get app {
    return Intl.message('App', name: 'app', desc: '', args: []);
  }

  /// `General`
  String get general {
    return Intl.message('General', name: 'general', desc: '', args: []);
  }

  /// `Startup and background`
  String get startupAndBackground {
    return Intl.message(
      'Startup and background',
      name: 'startupAndBackground',
      desc: '',
      args: [],
    );
  }

  /// `Requests and updates`
  String get requestsAndUpdates {
    return Intl.message(
      'Requests and updates',
      name: 'requestsAndUpdates',
      desc: '',
      args: [],
    );
  }

  /// `Logs and diagnostics`
  String get logsAndDiagnostics {
    return Intl.message(
      'Logs and diagnostics',
      name: 'logsAndDiagnostics',
      desc: '',
      args: [],
    );
  }

  /// `Unified delay`
  String get unifiedDelay {
    return Intl.message(
      'Unified delay',
      name: 'unifiedDelay',
      desc: '',
      args: [],
    );
  }

  /// `TCP concurrent`
  String get tcpConcurrent {
    return Intl.message(
      'TCP concurrent',
      name: 'tcpConcurrent',
      desc: '',
      args: [],
    );
  }

  /// `Geo low-memory mode`
  String get geodataLoader {
    return Intl.message(
      'Geo low-memory mode',
      name: 'geodataLoader',
      desc: '',
      args: [],
    );
  }

  /// `Requests`
  String get requests {
    return Intl.message('Requests', name: 'requests', desc: '', args: []);
  }

  /// `Recent requests`
  String get recentRequests {
    return Intl.message(
      'Recent requests',
      name: 'recentRequests',
      desc: '',
      args: [],
    );
  }

  /// `Find process`
  String get findProcessMode {
    return Intl.message(
      'Find process',
      name: 'findProcessMode',
      desc: '',
      args: [],
    );
  }

  /// `Init`
  String get init {
    return Intl.message('Init', name: 'init', desc: '', args: []);
  }

  /// `Never expires`
  String get infiniteTime {
    return Intl.message(
      'Never expires',
      name: 'infiniteTime',
      desc: '',
      args: [],
    );
  }

  /// `Connections`
  String get connections {
    return Intl.message('Connections', name: 'connections', desc: '', args: []);
  }

  /// `Live connections`
  String get liveConnections {
    return Intl.message(
      'Live connections',
      name: 'liveConnections',
      desc: '',
      args: [],
    );
  }

  /// `Inbound`
  String get inbound {
    return Intl.message('Inbound', name: 'inbound', desc: '', args: []);
  }

  /// `In use`
  String get inUse {
    return Intl.message('In use', name: 'inUse', desc: '', args: []);
  }

  /// `View`
  String get view {
    return Intl.message('View', name: 'view', desc: '', args: []);
  }

  /// `Cut`
  String get cut {
    return Intl.message('Cut', name: 'cut', desc: '', args: []);
  }

  /// `Copy`
  String get copy {
    return Intl.message('Copy', name: 'copy', desc: '', args: []);
  }

  /// `Couldn't copy to the clipboard. The selection may be too large. Please select less content and try again.`
  String get clipboardWriteFailed {
    return Intl.message(
      'Couldn\'t copy to the clipboard. The selection may be too large. Please select less content and try again.',
      name: 'clipboardWriteFailed',
      desc: '',
      args: [],
    );
  }

  /// `Paste`
  String get paste {
    return Intl.message('Paste', name: 'paste', desc: '', args: []);
  }

  /// `Test URL`
  String get testUrl {
    return Intl.message('Test URL', name: 'testUrl', desc: '', args: []);
  }

  /// `A change here reaches the core the next time the configuration is applied or the app starts.`
  String get testUrlApplyNote {
    return Intl.message(
      'A change here reaches the core the next time the configuration is applied or the app starts.',
      name: 'testUrlApplyNote',
      desc: '',
      args: [],
    );
  }

  /// `Sync`
  String get sync {
    return Intl.message('Sync', name: 'sync', desc: '', args: []);
  }

  /// `Hide from recent tasks`
  String get exclude {
    return Intl.message(
      'Hide from recent tasks',
      name: 'exclude',
      desc: '',
      args: [],
    );
  }

  /// `Compact`
  String get compact {
    return Intl.message('Compact', name: 'compact', desc: '', args: []);
  }

  /// `Delay`
  String get delay {
    return Intl.message('Delay', name: 'delay', desc: '', args: []);
  }

  /// `Style`
  String get style {
    return Intl.message('Style', name: 'style', desc: '', args: []);
  }

  /// `Sort`
  String get sort {
    return Intl.message('Sort', name: 'sort', desc: '', args: []);
  }

  /// `Affects only the app list on this page.`
  String get accessListOnlyNote {
    return Intl.message(
      'Affects only the app list on this page.',
      name: 'accessListOnlyNote',
      desc: '',
      args: [],
    );
  }

  /// `Columns`
  String get columns {
    return Intl.message('Columns', name: 'columns', desc: '', args: []);
  }

  /// `Proxy group`
  String get proxyGroup {
    return Intl.message('Proxy group', name: 'proxyGroup', desc: '', args: []);
  }

  /// `Go`
  String get go {
    return Intl.message('Go', name: 'go', desc: '', args: []);
  }

  /// `External link`
  String get externalLink {
    return Intl.message(
      'External link',
      name: 'externalLink',
      desc: '',
      args: [],
    );
  }

  /// `Auto close connections`
  String get autoCloseConnections {
    return Intl.message(
      'Auto close connections',
      name: 'autoCloseConnections',
      desc: '',
      args: [],
    );
  }

  /// `Auto close connections drops open connections when you switch proxies.`
  String get autoCloseConnectionsDesc {
    return Intl.message(
      'Auto close connections drops open connections when you switch proxies.',
      name: 'autoCloseConnectionsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Only count proxy traffic`
  String get onlyStatisticsProxy {
    return Intl.message(
      'Only count proxy traffic',
      name: 'onlyStatisticsProxy',
      desc: '',
      args: [],
    );
  }

  /// `Stop button in notification`
  String get showNotificationStopAction {
    return Intl.message(
      'Stop button in notification',
      name: 'showNotificationStopAction',
      desc: '',
      args: [],
    );
  }

  /// `Pure black mode`
  String get pureBlackMode {
    return Intl.message(
      'Pure black mode',
      name: 'pureBlackMode',
      desc: '',
      args: [],
    );
  }

  /// `Liquid Glass`
  String get liquidGlass {
    return Intl.message(
      'Liquid Glass',
      name: 'liquidGlass',
      desc: '',
      args: [],
    );
  }

  /// `TCP keep-alive interval`
  String get keepAliveIntervalDesc {
    return Intl.message(
      'TCP keep-alive interval',
      name: 'keepAliveIntervalDesc',
      desc: '',
      args: [],
    );
  }

  /// ` entries`
  String get entries {
    return Intl.message(' entries', name: 'entries', desc: '', args: []);
  }

  /// `Local`
  String get local {
    return Intl.message('Local', name: 'local', desc: '', args: []);
  }

  /// `Remote`
  String get remote {
    return Intl.message('Remote', name: 'remote', desc: '', args: []);
  }

  /// `Mode`
  String get mode {
    return Intl.message('Mode', name: 'mode', desc: '', args: []);
  }

  /// `Time`
  String get time {
    return Intl.message('Time', name: 'time', desc: '', args: []);
  }

  /// `Source`
  String get source {
    return Intl.message('Source', name: 'source', desc: '', args: []);
  }

  /// `Action`
  String get action {
    return Intl.message('Action', name: 'action', desc: '', args: []);
  }

  /// `Smart selection`
  String get intelligentSelected {
    return Intl.message(
      'Smart selection',
      name: 'intelligentSelected',
      desc: '',
      args: [],
    );
  }

  /// `Import from clipboard`
  String get clipboardImport {
    return Intl.message(
      'Import from clipboard',
      name: 'clipboardImport',
      desc: '',
      args: [],
    );
  }

  /// `Export to clipboard`
  String get clipboardExport {
    return Intl.message(
      'Export to clipboard',
      name: 'clipboardExport',
      desc: '',
      args: [],
    );
  }

  /// `Tight`
  String get tight {
    return Intl.message('Tight', name: 'tight', desc: '', args: []);
  }

  /// `Standard`
  String get standard {
    return Intl.message('Standard', name: 'standard', desc: '', args: []);
  }

  /// `Loose`
  String get loose {
    return Intl.message('Loose', name: 'loose', desc: '', args: []);
  }

  /// `Sort profiles`
  String get profilesSort {
    return Intl.message(
      'Sort profiles',
      name: 'profilesSort',
      desc: '',
      args: [],
    );
  }

  /// `Start`
  String get start {
    return Intl.message('Start', name: 'start', desc: '', args: []);
  }

  /// `Run time`
  String get runTime {
    return Intl.message('Run time', name: 'runTime', desc: '', args: []);
  }

  /// `Stop`
  String get stop {
    return Intl.message('Stop', name: 'stop', desc: '', args: []);
  }

  /// `Key`
  String get key {
    return Intl.message('Key', name: 'key', desc: '', args: []);
  }

  /// `Value`
  String get value {
    return Intl.message('Value', name: 'value', desc: '', args: []);
  }

  /// `VPN routes all system traffic through VpnService automatically.`
  String get vpnEnableDesc {
    return Intl.message(
      'VPN routes all system traffic through VpnService automatically.',
      name: 'vpnEnableDesc',
      desc: '',
      args: [],
    );
  }

  /// `Options`
  String get options {
    return Intl.message('Options', name: 'options', desc: '', args: []);
  }

  /// `Enabled`
  String get enabled {
    return Intl.message('Enabled', name: 'enabled', desc: '', args: []);
  }

  /// `Disabled`
  String get disabled {
    return Intl.message('Disabled', name: 'disabled', desc: '', args: []);
  }

  /// `UWP loopback exemption`
  String get loopback {
    return Intl.message(
      'UWP loopback exemption',
      name: 'loopback',
      desc: '',
      args: [],
    );
  }

  /// `Proxy providers`
  String get proxyProviders {
    return Intl.message(
      'Proxy providers',
      name: 'proxyProviders',
      desc: '',
      args: [],
    );
  }

  /// `Rule providers`
  String get ruleProviders {
    return Intl.message(
      'Rule providers',
      name: 'ruleProviders',
      desc: '',
      args: [],
    );
  }

  /// `The rule set has no usable entries`
  String get ruleSetEmptyTip {
    return Intl.message(
      'The rule set has no usable entries',
      name: 'ruleSetEmptyTip',
      desc: '',
      args: [],
    );
  }

  /// `The rule set mixes domains and IP ranges, so its type cannot be told`
  String get ruleSetMixedTip {
    return Intl.message(
      'The rule set mixes domains and IP ranges, so its type cannot be told',
      name: 'ruleSetMixedTip',
      desc: '',
      args: [],
    );
  }

  /// `This mrs file cannot be read. Please make sure the file is complete and in mrs format, then try again.`
  String get ruleSetInvalidTip {
    return Intl.message(
      'This mrs file cannot be read. Please make sure the file is complete and in mrs format, then try again.',
      name: 'ruleSetInvalidTip',
      desc: '',
      args: [],
    );
  }

  /// `The core is not connected. Start the core and try again.`
  String get coreNotConnectedTip {
    return Intl.message(
      'The core is not connected. Start the core and try again.',
      name: 'coreNotConnectedTip',
      desc: '',
      args: [],
    );
  }

  /// `Subscription info`
  String get subscriptionInfo {
    return Intl.message(
      'Subscription info',
      name: 'subscriptionInfo',
      desc: '',
      args: [],
    );
  }

  /// `Server`
  String get server {
    return Intl.message('Server', name: 'server', desc: '', args: []);
  }

  /// `Dialer proxy`
  String get dialerProxy {
    return Intl.message(
      'Dialer proxy',
      name: 'dialerProxy',
      desc: '',
      args: [],
    );
  }

  /// `Write to system`
  String get writeToSystem {
    return Intl.message(
      'Write to system',
      name: 'writeToSystem',
      desc: '',
      args: [],
    );
  }

  /// `Sniffer`
  String get sniffer {
    return Intl.message('Sniffer', name: 'sniffer', desc: '', args: []);
  }

  /// `Force DNS mapping`
  String get forceDnsMapping {
    return Intl.message(
      'Force DNS mapping',
      name: 'forceDnsMapping',
      desc: '',
      args: [],
    );
  }

  /// `Parse pure IP`
  String get parsePureIp {
    return Intl.message(
      'Parse pure IP',
      name: 'parsePureIp',
      desc: '',
      args: [],
    );
  }

  /// `Force domains`
  String get forceDomain {
    return Intl.message(
      'Force domains',
      name: 'forceDomain',
      desc: '',
      args: [],
    );
  }

  /// `Skip domains`
  String get skipDomain {
    return Intl.message('Skip domains', name: 'skipDomain', desc: '', args: []);
  }

  /// `Skip source addresses`
  String get skipSrcAddress {
    return Intl.message(
      'Skip source addresses',
      name: 'skipSrcAddress',
      desc: '',
      args: [],
    );
  }

  /// `Skip destination addresses`
  String get skipDstAddress {
    return Intl.message(
      'Skip destination addresses',
      name: 'skipDstAddress',
      desc: '',
      args: [],
    );
  }

  /// `Ports`
  String get ports {
    return Intl.message('Ports', name: 'ports', desc: '', args: []);
  }

  /// `Override entries`
  String get overrideEntries {
    return Intl.message(
      'Override entries',
      name: 'overrideEntries',
      desc: '',
      args: [],
    );
  }

  /// `Add override entry`
  String get addOverrideEntry {
    return Intl.message(
      'Add override entry',
      name: 'addOverrideEntry',
      desc: '',
      args: [],
    );
  }

  /// `Entries added here replace the DNS of every URL and file profile; anything not added keeps the profile's own setting. Custom profiles set their DNS in their content.`
  String get dnsOverrideDesc {
    return Intl.message(
      'Entries added here replace the DNS of every URL and file profile; anything not added keeps the profile\'s own setting. Custom profiles set their DNS in their content.',
      name: 'dnsOverrideDesc',
      desc: '',
      args: [],
    );
  }

  /// `Health check`
  String get healthCheck {
    return Intl.message(
      'Health check',
      name: 'healthCheck',
      desc: '',
      args: [],
    );
  }

  /// `Discard the changes?`
  String get discardChanges {
    return Intl.message(
      'Discard the changes?',
      name: 'discardChanges',
      desc: '',
      args: [],
    );
  }

  /// `Quick edit`
  String get quickEdit {
    return Intl.message('Quick edit', name: 'quickEdit', desc: '', args: []);
  }

  /// `Status`
  String get status {
    return Intl.message('Status', name: 'status', desc: '', args: []);
  }

  /// `With DNS off, the system DNS is used.`
  String get statusDesc {
    return Intl.message(
      'With DNS off, the system DNS is used.',
      name: 'statusDesc',
      desc: '',
      args: [],
    );
  }

  /// `Respect rules`
  String get respectRules {
    return Intl.message(
      'Respect rules',
      name: 'respectRules',
      desc: '',
      args: [],
    );
  }

  /// `Respect rules routes DNS connections by the rules and needs a Proxy Server Nameserver.`
  String get respectRulesDesc {
    return Intl.message(
      'Respect rules routes DNS connections by the rules and needs a Proxy Server Nameserver.',
      name: 'respectRulesDesc',
      desc: '',
      args: [],
    );
  }

  /// `DNS mode`
  String get dnsMode {
    return Intl.message('DNS mode', name: 'dnsMode', desc: '', args: []);
  }

  /// `Fake-IP range`
  String get fakeipRange {
    return Intl.message(
      'Fake-IP range',
      name: 'fakeipRange',
      desc: '',
      args: [],
    );
  }

  /// `Fake-IP filter`
  String get fakeipFilter {
    return Intl.message(
      'Fake-IP filter',
      name: 'fakeipFilter',
      desc: '',
      args: [],
    );
  }

  /// `Use hosts`
  String get useHosts {
    return Intl.message('Use hosts', name: 'useHosts', desc: '', args: []);
  }

  /// `Use system hosts`
  String get useSystemHosts {
    return Intl.message(
      'Use system hosts',
      name: 'useSystemHosts',
      desc: '',
      args: [],
    );
  }

  /// `Fallback filter`
  String get fallbackFilter {
    return Intl.message(
      'Fallback filter',
      name: 'fallbackFilter',
      desc: '',
      args: [],
    );
  }

  /// `Domain`
  String get domain {
    return Intl.message('Domain', name: 'domain', desc: '', args: []);
  }

  /// `Listen routing mark`
  String get listenRoutingMark {
    return Intl.message(
      'Listen routing mark',
      name: 'listenRoutingMark',
      desc: '',
      args: [],
    );
  }

  /// `Listen routing mark works only on Linux.`
  String get listenRoutingMarkDesc {
    return Intl.message(
      'Listen routing mark works only on Linux.',
      name: 'listenRoutingMarkDesc',
      desc: '',
      args: [],
    );
  }

  /// `IPv6 timeout (ms)`
  String get ipv6Timeout {
    return Intl.message(
      'IPv6 timeout (ms)',
      name: 'ipv6Timeout',
      desc: '',
      args: [],
    );
  }

  /// `Cache algorithm`
  String get cacheAlgorithm {
    return Intl.message(
      'Cache algorithm',
      name: 'cacheAlgorithm',
      desc: '',
      args: [],
    );
  }

  /// `Cache size`
  String get cacheMaxSize {
    return Intl.message('Cache size', name: 'cacheMaxSize', desc: '', args: []);
  }

  /// `Fake-IP range (IPv6)`
  String get fakeipRange6 {
    return Intl.message(
      'Fake-IP range (IPv6)',
      name: 'fakeipRange6',
      desc: '',
      args: [],
    );
  }

  /// `Fake-IP filter mode`
  String get fakeipFilterMode {
    return Intl.message(
      'Fake-IP filter mode',
      name: 'fakeipFilterMode',
      desc: '',
      args: [],
    );
  }

  /// `In Fake-IP filter mode, blacklist excludes matches, whitelist fakes only matches, and rule matches as rules.`
  String get fakeipFilterModeDesc {
    return Intl.message(
      'In Fake-IP filter mode, blacklist excludes matches, whitelist fakes only matches, and rule matches as rules.',
      name: 'fakeipFilterModeDesc',
      desc: '',
      args: [],
    );
  }

  /// `Fake-IP TTL`
  String get fakeipTtl {
    return Intl.message('Fake-IP TTL', name: 'fakeipTtl', desc: '', args: []);
  }

  /// `Reset`
  String get reset {
    return Intl.message('Reset', name: 'reset', desc: '', args: []);
  }

  /// `Show/Hide`
  String get actionView {
    return Intl.message('Show/Hide', name: 'actionView', desc: '', args: []);
  }

  /// `Start/Stop`
  String get actionStart {
    return Intl.message('Start/Stop', name: 'actionStart', desc: '', args: []);
  }

  /// `Switch mode`
  String get actionMode {
    return Intl.message('Switch mode', name: 'actionMode', desc: '', args: []);
  }

  /// `System proxy`
  String get actionProxy {
    return Intl.message(
      'System proxy',
      name: 'actionProxy',
      desc: '',
      args: [],
    );
  }

  /// `TUN`
  String get actionTun {
    return Intl.message('TUN', name: 'actionTun', desc: '', args: []);
  }

  /// `Rule mode`
  String get actionRuleMode {
    return Intl.message(
      'Rule mode',
      name: 'actionRuleMode',
      desc: '',
      args: [],
    );
  }

  /// `Global mode`
  String get actionGlobalMode {
    return Intl.message(
      'Global mode',
      name: 'actionGlobalMode',
      desc: '',
      args: [],
    );
  }

  /// `Direct mode`
  String get actionDirectMode {
    return Intl.message(
      'Direct mode',
      name: 'actionDirectMode',
      desc: '',
      args: [],
    );
  }

  /// `Test all delays`
  String get actionDelayTest {
    return Intl.message(
      'Test all delays',
      name: 'actionDelayTest',
      desc: '',
      args: [],
    );
  }

  /// `Testing delays…`
  String get actionDelayTesting {
    return Intl.message(
      'Testing delays…',
      name: 'actionDelayTesting',
      desc: '',
      args: [],
    );
  }

  /// `Update profiles`
  String get actionUpdateProfiles {
    return Intl.message(
      'Update profiles',
      name: 'actionUpdateProfiles',
      desc: '',
      args: [],
    );
  }

  /// `Disclaimer`
  String get disclaimer {
    return Intl.message('Disclaimer', name: 'disclaimer', desc: '', args: []);
  }

  /// `Before using Vessel ("the Software"), please read this statement carefully and make sure you understand all of it. Tapping "Agree" means you have read, understood, and accept every term below. If you do not agree, tap "Exit" and stop using the Software.`
  String get disclaimerDesc {
    return Intl.message(
      'Before using Vessel ("the Software"), please read this statement carefully and make sure you understand all of it. Tapping "Agree" means you have read, understood, and accept every term below. If you do not agree, tap "Exit" and stop using the Software.',
      name: 'disclaimerDesc',
      desc: '',
      args: [],
    );
  }

  /// `Nature of the software`
  String get disclaimerSoftwareTitle {
    return Intl.message(
      'Nature of the software',
      name: 'disclaimerSoftwareTitle',
      desc: '',
      args: [],
    );
  }

  /// `The Software is an open-source network proxy client built on the Clash.Meta (mihomo) core. It only provides local tooling such as configuration management, rule-based routing, and traffic forwarding.`
  String get disclaimerSoftwareContent {
    return Intl.message(
      'The Software is an open-source network proxy client built on the Clash.Meta (mihomo) core. It only provides local tooling such as configuration management, rule-based routing, and traffic forwarding.',
      name: 'disclaimerSoftwareContent',
      desc: '',
      args: [],
    );
  }

  /// `The Software itself does not provide any proxy server, node, subscription, or network access service, and has no partnership, agency, or guarantee relationship with any provider of such services.`
  String get disclaimerNoServiceStatement {
    return Intl.message(
      'The Software itself does not provide any proxy server, node, subscription, or network access service, and has no partnership, agency, or guarantee relationship with any provider of such services.',
      name: 'disclaimerNoServiceStatement',
      desc: '',
      args: [],
    );
  }

  /// `Restrictions on use`
  String get disclaimerUsageTitle {
    return Intl.message(
      'Restrictions on use',
      name: 'disclaimerUsageTitle',
      desc: '',
      args: [],
    );
  }

  /// `The Software is intended only for non-commercial uses such as learning, exchange, and technical research. Using it for any commercial purpose is strictly prohibited, including but not limited to paid distribution, bundled sales, use as part of a commercial service, or doing business in the name of the Software. Any commercial activity is unrelated to the Software and its developers.\n\nUsing the Software for anything that violates the laws and regulations of your country or region is strictly prohibited, including but not limited to bypassing lawfully imposed network access restrictions, spreading illegal content, launching network attacks, or infringing the lawful rights of others.`
  String get disclaimerUsageContent {
    return Intl.message(
      'The Software is intended only for non-commercial uses such as learning, exchange, and technical research. Using it for any commercial purpose is strictly prohibited, including but not limited to paid distribution, bundled sales, use as part of a commercial service, or doing business in the name of the Software. Any commercial activity is unrelated to the Software and its developers.\n\nUsing the Software for anything that violates the laws and regulations of your country or region is strictly prohibited, including but not limited to bypassing lawfully imposed network access restrictions, spreading illegal content, launching network attacks, or infringing the lawful rights of others.',
      name: 'disclaimerUsageContent',
      desc: '',
      args: [],
    );
  }

  /// `Your responsibility`
  String get disclaimerResponsibilityTitle {
    return Intl.message(
      'Your responsibility',
      name: 'disclaimerResponsibilityTitle',
      desc: '',
      args: [],
    );
  }

  /// `You are responsible for making sure that using the Software is lawful where you live, and you alone bear the legal responsibility for everything you do with it and its consequences.\n\nThe subscriptions, nodes, and configurations you import are your own choice. Whether their source is lawful, their content is safe, and their service is reliable is a matter between you and their providers.`
  String get disclaimerResponsibilityContent {
    return Intl.message(
      'You are responsible for making sure that using the Software is lawful where you live, and you alone bear the legal responsibility for everything you do with it and its consequences.\n\nThe subscriptions, nodes, and configurations you import are your own choice. Whether their source is lawful, their content is safe, and their service is reliable is a matter between you and their providers.',
      name: 'disclaimerResponsibilityContent',
      desc: '',
      args: [],
    );
  }

  /// `Third-party content`
  String get disclaimerThirdPartyTitle {
    return Intl.message(
      'Third-party content',
      name: 'disclaimerThirdPartyTitle',
      desc: '',
      args: [],
    );
  }

  /// `Subscription links, configuration files, rule sets, scripts, external resources, and external links are all provided by third parties. The developers cannot and do not review or guarantee their legality, accuracy, security, or availability.\n\nAny data leak, financial loss, account ban, or other loss caused by third-party content is to be settled between you and the third party; the developers bear no responsibility for it.`
  String get disclaimerThirdPartyContent {
    return Intl.message(
      'Subscription links, configuration files, rule sets, scripts, external resources, and external links are all provided by third parties. The developers cannot and do not review or guarantee their legality, accuracy, security, or availability.\n\nAny data leak, financial loss, account ban, or other loss caused by third-party content is to be settled between you and the third party; the developers bear no responsibility for it.',
      name: 'disclaimerThirdPartyContent',
      desc: '',
      args: [],
    );
  }

  /// `No warranty`
  String get disclaimerWarrantyTitle {
    return Intl.message(
      'No warranty',
      name: 'disclaimerWarrantyTitle',
      desc: '',
      args: [],
    );
  }

  /// `The Software is provided "as is" and "as available", without warranty of any kind, express or implied, including but not limited to warranties of merchantability, fitness for a particular purpose, non-infringement, uninterrupted availability, freedom from errors, or freedom from security vulnerabilities.\n\nThe developers do not guarantee that the Software will meet your needs or that it will run without interruption or error.`
  String get disclaimerWarrantyContent {
    return Intl.message(
      'The Software is provided "as is" and "as available", without warranty of any kind, express or implied, including but not limited to warranties of merchantability, fitness for a particular purpose, non-infringement, uninterrupted availability, freedom from errors, or freedom from security vulnerabilities.\n\nThe developers do not guarantee that the Software will meet your needs or that it will run without interruption or error.',
      name: 'disclaimerWarrantyContent',
      desc: '',
      args: [],
    );
  }

  /// `Limitation of liability`
  String get disclaimerLiabilityTitle {
    return Intl.message(
      'Limitation of liability',
      name: 'disclaimerLiabilityTitle',
      desc: '',
      args: [],
    );
  }

  /// `To the maximum extent permitted by applicable law, neither the developers nor any contributor shall be liable for any direct, indirect, incidental, special, punitive, or consequential damages arising from the use of or inability to use the Software, including but not limited to data loss, device damage, network failures, business interruption, lost profits, or any resulting legal dispute, even if advised of the possibility of such damages.`
  String get disclaimerLiabilityContent {
    return Intl.message(
      'To the maximum extent permitted by applicable law, neither the developers nor any contributor shall be liable for any direct, indirect, incidental, special, punitive, or consequential damages arising from the use of or inability to use the Software, including but not limited to data loss, device damage, network failures, business interruption, lost profits, or any resulting legal dispute, even if advised of the possibility of such damages.',
      name: 'disclaimerLiabilityContent',
      desc: '',
      args: [],
    );
  }

  /// `Data collection and privacy`
  String get disclaimerPrivacyTitle {
    return Intl.message(
      'Data collection and privacy',
      name: 'disclaimerPrivacyTitle',
      desc: '',
      args: [],
    );
  }

  /// `The Software does not collect or upload your subscription URLs, node details, configuration content, visited websites, connection records, traffic content, or logs. This data stays on your device and the developers have no access to it.\n\nThe Software only reaches the network when you use a feature that needs it, such as fetching the subscription URL you provided when updating a profile, or contacting GitHub when checking for updates.\n\nThe Software includes no analytics or crash reporting service on any platform.`
  String get disclaimerPrivacyContent {
    return Intl.message(
      'The Software does not collect or upload your subscription URLs, node details, configuration content, visited websites, connection records, traffic content, or logs. This data stays on your device and the developers have no access to it.\n\nThe Software only reaches the network when you use a feature that needs it, such as fetching the subscription URL you provided when updating a profile, or contacting GitHub when checking for updates.\n\nThe Software includes no analytics or crash reporting service on any platform.',
      name: 'disclaimerPrivacyContent',
      desc: '',
      args: [],
    );
  }

  /// `Open-source license`
  String get disclaimerLicenseTitle {
    return Intl.message(
      'Open-source license',
      name: 'disclaimerLicenseTitle',
      desc: '',
      args: [],
    );
  }

  /// `The Software is open source under the GPL-3.0 license. You may use, modify, and distribute it freely as long as you comply with that license, which requires derivative works to be released under GPL-3.0 as well and the original copyright notices to be kept.\n\nThird-party components in the Software, including the Clash.Meta core, follow their own licenses. The original authors are not responsible for any issue arising from modified or redistributed versions.`
  String get disclaimerLicenseContent {
    return Intl.message(
      'The Software is open source under the GPL-3.0 license. You may use, modify, and distribute it freely as long as you comply with that license, which requires derivative works to be released under GPL-3.0 as well and the original copyright notices to be kept.\n\nThird-party components in the Software, including the Clash.Meta core, follow their own licenses. The original authors are not responsible for any issue arising from modified or redistributed versions.',
      name: 'disclaimerLicenseContent',
      desc: '',
      args: [],
    );
  }

  /// `Changes to this statement`
  String get disclaimerChangesTitle {
    return Intl.message(
      'Changes to this statement',
      name: 'disclaimerChangesTitle',
      desc: '',
      args: [],
    );
  }

  /// `The developers may revise this statement with any release, and the revision takes effect when that release is published. Continuing to use the Software after updating means you accept the revised statement.`
  String get disclaimerChangesContent {
    return Intl.message(
      'The developers may revise this statement with any release, and the revision takes effect when that release is published. Continuing to use the Software after updating means you accept the revised statement.',
      name: 'disclaimerChangesContent',
      desc: '',
      args: [],
    );
  }

  /// `Acceptance`
  String get disclaimerAcceptTitle {
    return Intl.message(
      'Acceptance',
      name: 'disclaimerAcceptTitle',
      desc: '',
      args: [],
    );
  }

  /// `By installing, copying, or using the Software, you are deemed to have read and agreed to this entire statement. If you disagree with any of its terms, stop using and uninstall the Software immediately.`
  String get disclaimerAcceptContent {
    return Intl.message(
      'By installing, copying, or using the Software, you are deemed to have read and agreed to this entire statement. If you disagree with any of its terms, stop using and uninstall the Software immediately.',
      name: 'disclaimerAcceptContent',
      desc: '',
      args: [],
    );
  }

  /// `Restate the statement`
  String get disclaimerRestateTitle {
    return Intl.message(
      'Restate the statement',
      name: 'disclaimerRestateTitle',
      desc: '',
      args: [],
    );
  }

  /// `To confirm you understand, enter the following statement in full in the field below:`
  String get disclaimerRestateTip {
    return Intl.message(
      'To confirm you understand, enter the following statement in full in the field below:',
      name: 'disclaimerRestateTip',
      desc: '',
      args: [],
    );
  }

  /// `Enter the statement above`
  String get disclaimerRestateHint {
    return Intl.message(
      'Enter the statement above',
      name: 'disclaimerRestateHint',
      desc: '',
      args: [],
    );
  }

  /// `Does not match the statement`
  String get disclaimerRestateMismatch {
    return Intl.message(
      'Does not match the statement',
      name: 'disclaimerRestateMismatch',
      desc: '',
      args: [],
    );
  }

  /// `Confirm the statement`
  String get disclaimerAcknowledgeTitle {
    return Intl.message(
      'Confirm the statement',
      name: 'disclaimerAcknowledgeTitle',
      desc: '',
      args: [],
    );
  }

  /// `To confirm you understand, read the following statement and check the box below:`
  String get disclaimerAcknowledgeTip {
    return Intl.message(
      'To confirm you understand, read the following statement and check the box below:',
      name: 'disclaimerAcknowledgeTip',
      desc: '',
      args: [],
    );
  }

  /// `I have read and understand this statement`
  String get disclaimerAcknowledgeLabel {
    return Intl.message(
      'I have read and understand this statement',
      name: 'disclaimerAcknowledgeLabel',
      desc: '',
      args: [],
    );
  }

  /// `Agree`
  String get agree {
    return Intl.message('Agree', name: 'agree', desc: '', args: []);
  }

  /// `Remove`
  String get remove {
    return Intl.message('Remove', name: 'remove', desc: '', args: []);
  }

  /// `With IPv6 on, the VPN allows IPv6 inbound.`
  String get ipv6InboundDesc {
    return Intl.message(
      'With IPv6 on, the VPN allows IPv6 inbound.',
      name: 'ipv6InboundDesc',
      desc: '',
      args: [],
    );
  }

  /// `Export logs`
  String get exportLogs {
    return Intl.message('Export logs', name: 'exportLogs', desc: '', args: []);
  }

  /// `Export successful`
  String get exportSuccess {
    return Intl.message(
      'Export successful',
      name: 'exportSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Filter`
  String get filter {
    return Intl.message('Filter', name: 'filter', desc: '', args: []);
  }

  /// `Hide timed-out proxies`
  String get hideTimeoutProxies {
    return Intl.message(
      'Hide timed-out proxies',
      name: 'hideTimeoutProxies',
      desc: '',
      args: [],
    );
  }

  /// `Leave out proxies whose last delay test timed out`
  String get hideTimeoutProxiesDesc {
    return Intl.message(
      'Leave out proxies whose last delay test timed out',
      name: 'hideTimeoutProxiesDesc',
      desc: '',
      args: [],
    );
  }

  /// `Stack mode`
  String get stackMode {
    return Intl.message('Stack mode', name: 'stackMode', desc: '', args: []);
  }

  /// `Network`
  String get network {
    return Intl.message('Network', name: 'network', desc: '', args: []);
  }

  /// `Bypass domains`
  String get bypassDomain {
    return Intl.message(
      'Bypass domains',
      name: 'bypassDomain',
      desc: '',
      args: [],
    );
  }

  /// `Bypass domains apply only while the system proxy is on.`
  String get bypassDomainDesc {
    return Intl.message(
      'Bypass domains apply only while the system proxy is on.',
      name: 'bypassDomainDesc',
      desc: '',
      args: [],
    );
  }

  /// `Icon`
  String get icon {
    return Intl.message('Icon', name: 'icon', desc: '', args: []);
  }

  /// `No data`
  String get noData {
    return Intl.message('No data', name: 'noData', desc: '', args: []);
  }

  /// `Toggle`
  String get toggle {
    return Intl.message('Toggle', name: 'toggle', desc: '', args: []);
  }

  /// `System`
  String get system {
    return Intl.message('System', name: 'system', desc: '', args: []);
  }

  /// `Route addresses`
  String get routeAddress {
    return Intl.message(
      'Route addresses',
      name: 'routeAddress',
      desc: '',
      args: [],
    );
  }

  /// `Outbound interface`
  String get interfaceNameMode {
    return Intl.message(
      'Outbound interface',
      name: 'interfaceNameMode',
      desc: '',
      args: [],
    );
  }

  /// `Clear`
  String get interfaceNameModeClear {
    return Intl.message(
      'Clear',
      name: 'interfaceNameModeClear',
      desc: '',
      args: [],
    );
  }

  /// `Follow config`
  String get interfaceNameModeFollow {
    return Intl.message(
      'Follow config',
      name: 'interfaceNameModeFollow',
      desc: '',
      args: [],
    );
  }

  /// `Custom`
  String get interfaceNameModeCustom {
    return Intl.message(
      'Custom',
      name: 'interfaceNameModeCustom',
      desc: '',
      args: [],
    );
  }

  /// `Interface name`
  String get interfaceName {
    return Intl.message(
      'Interface name',
      name: 'interfaceName',
      desc: '',
      args: [],
    );
  }

  /// `Interface name is the network interface outbound connections use.`
  String get interfaceNameDesc {
    return Intl.message(
      'Interface name is the network interface outbound connections use.',
      name: 'interfaceNameDesc',
      desc: '',
      args: [],
    );
  }

  /// `Copy environment variables`
  String get copyEnvVar {
    return Intl.message(
      'Copy environment variables',
      name: 'copyEnvVar',
      desc: '',
      args: [],
    );
  }

  /// `Memory info`
  String get memoryInfo {
    return Intl.message('Memory info', name: 'memoryInfo', desc: '', args: []);
  }

  /// `Total`
  String get total {
    return Intl.message('Total', name: 'total', desc: '', args: []);
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `The file has been modified. Save the changes?`
  String get fileIsUpdate {
    return Intl.message(
      'The file has been modified. Save the changes?',
      name: 'fileIsUpdate',
      desc: '',
      args: [],
    );
  }

  /// `The profile has been modified. Turn off auto update?`
  String get profileHasUpdate {
    return Intl.message(
      'The profile has been modified. Turn off auto update?',
      name: 'profileHasUpdate',
      desc: '',
      args: [],
    );
  }

  /// `Cache the changes?`
  String get hasCacheChange {
    return Intl.message(
      'Cache the changes?',
      name: 'hasCacheChange',
      desc: '',
      args: [],
    );
  }

  /// `Copied successfully`
  String get copySuccess {
    return Intl.message(
      'Copied successfully',
      name: 'copySuccess',
      desc: '',
      args: [],
    );
  }

  /// `Copy link`
  String get copyLink {
    return Intl.message('Copy link', name: 'copyLink', desc: '', args: []);
  }

  /// `Export file`
  String get exportFile {
    return Intl.message('Export file', name: 'exportFile', desc: '', args: []);
  }

  /// `The cache is corrupted. Clear it?`
  String get cacheCorrupt {
    return Intl.message(
      'The cache is corrupted. Clear it?',
      name: 'cacheCorrupt',
      desc: '',
      args: [],
    );
  }

  /// `Relies on a third-party API; for reference only`
  String get detectionTip {
    return Intl.message(
      'Relies on a third-party API; for reference only',
      name: 'detectionTip',
      desc: '',
      args: [],
    );
  }

  /// `Listen`
  String get listen {
    return Intl.message('Listen', name: 'listen', desc: '', args: []);
  }

  /// `Undo`
  String get undo {
    return Intl.message('Undo', name: 'undo', desc: '', args: []);
  }

  /// `Redo`
  String get redo {
    return Intl.message('Redo', name: 'redo', desc: '', args: []);
  }

  /// `Word wrap`
  String get lineWrap {
    return Intl.message('Word wrap', name: 'lineWrap', desc: '', args: []);
  }

  /// `None`
  String get none {
    return Intl.message('None', name: 'none', desc: '', args: []);
  }

  /// `Add rule`
  String get addRule {
    return Intl.message('Add rule', name: 'addRule', desc: '', args: []);
  }

  /// `Content`
  String get content {
    return Intl.message('Content', name: 'content', desc: '', args: []);
  }

  /// `Rule target`
  String get ruleTarget {
    return Intl.message('Rule target', name: 'ruleTarget', desc: '', args: []);
  }

  /// `MATCH-TARGET`
  String get matchTarget {
    return Intl.message(
      'MATCH-TARGET',
      name: 'matchTarget',
      desc: '',
      args: [],
    );
  }

  /// `Don't resolve IP`
  String get noResolve {
    return Intl.message(
      'Don\'t resolve IP',
      name: 'noResolve',
      desc: '',
      args: [],
    );
  }

  /// `Save the changes?`
  String get saveChanges {
    return Intl.message(
      'Save the changes?',
      name: 'saveChanges',
      desc: '',
      args: [],
    );
  }

  /// `Pure black`
  String get pureBlack {
    return Intl.message('Pure black', name: 'pureBlack', desc: '', args: []);
  }

  /// `Grid`
  String get grid {
    return Intl.message('Grid', name: 'grid', desc: '', args: []);
  }

  /// `Sliders`
  String get sliders {
    return Intl.message('Sliders', name: 'sliders', desc: '', args: []);
  }

  /// `Hue`
  String get hue {
    return Intl.message('Hue', name: 'hue', desc: '', args: []);
  }

  /// `Saturation`
  String get saturation {
    return Intl.message('Saturation', name: 'saturation', desc: '', args: []);
  }

  /// `Brightness`
  String get brightness {
    return Intl.message('Brightness', name: 'brightness', desc: '', args: []);
  }

  /// `Hex`
  String get hex {
    return Intl.message('Hex', name: 'hex', desc: '', args: []);
  }

  /// `Data maintenance`
  String get developerMode {
    return Intl.message(
      'Data maintenance',
      name: 'developerMode',
      desc: '',
      args: [],
    );
  }

  /// `Crash detected`
  String get crashDetected {
    return Intl.message(
      'Crash detected',
      name: 'crashDetected',
      desc: '',
      args: [],
    );
  }

  /// `The app failed to finish launching twice in a row. To break the loop, the profile {name} has been deselected and automatic setup was skipped. You can select it again at any time.`
  String crashDetectedTip(Object name) {
    return Intl.message(
      'The app failed to finish launching twice in a row. To break the loop, the profile $name has been deselected and automatic setup was skipped. You can select it again at any time.',
      name: 'crashDetectedTip',
      desc: '',
      args: [name],
    );
  }

  /// `Launch did not finish`
  String get launchInterrupted {
    return Intl.message(
      'Launch did not finish',
      name: 'launchInterrupted',
      desc: '',
      args: [],
    );
  }

  /// `The app exited unexpectedly while it was starting up last time. Automatic setup was skipped for this launch; you can start it manually to retry.`
  String get launchInterruptedTip {
    return Intl.message(
      'The app exited unexpectedly while it was starting up last time. Automatic setup was skipped for this launch; you can start it manually to retry.',
      name: 'launchInterruptedTip',
      desc: '',
      args: [],
    );
  }

  /// `Clear data`
  String get clearData {
    return Intl.message('Clear data', name: 'clearData', desc: '', args: []);
  }

  /// `Text scaling`
  String get textScale {
    return Intl.message('Text scaling', name: 'textScale', desc: '', args: []);
  }

  /// `Text in the app will look like this`
  String get textScalePreview {
    return Intl.message(
      'Text in the app will look like this',
      name: 'textScalePreview',
      desc: '',
      args: [],
    );
  }

  /// `Follow system`
  String get followSystem {
    return Intl.message(
      'Follow system',
      name: 'followSystem',
      desc: '',
      args: [],
    );
  }

  /// `Internet`
  String get internet {
    return Intl.message('Internet', name: 'internet', desc: '', args: []);
  }

  /// `System apps`
  String get systemApp {
    return Intl.message('System apps', name: 'systemApp', desc: '', args: []);
  }

  /// `No-network apps`
  String get noNetworkApp {
    return Intl.message(
      'No-network apps',
      name: 'noNetworkApp',
      desc: '',
      args: [],
    );
  }

  /// `{label} cannot be empty`
  String emptyTip(Object label) {
    return Intl.message(
      '$label cannot be empty',
      name: 'emptyTip',
      desc: '',
      args: [label],
    );
  }

  /// `{label} must be a URL`
  String urlTip(Object label) {
    return Intl.message(
      '$label must be a URL',
      name: 'urlTip',
      desc: '',
      args: [label],
    );
  }

  /// `Not a subscription link or a proxy share link. Please paste a complete subscription or proxy share link and try again.`
  String get invalidLinkTip {
    return Intl.message(
      'Not a subscription link or a proxy share link. Please paste a complete subscription or proxy share link and try again.',
      name: 'invalidLinkTip',
      desc: '',
      args: [],
    );
  }

  /// `{label} must be a number`
  String numberTip(Object label) {
    return Intl.message(
      '$label must be a number',
      name: 'numberTip',
      desc: '',
      args: [label],
    );
  }

  /// `{label} must be between {min} and {max}`
  String numberRangeTip(Object label, Object min, Object max) {
    return Intl.message(
      '$label must be between $min and $max',
      name: 'numberRangeTip',
      desc: '',
      args: [label, min, max],
    );
  }

  /// `Interval`
  String get interval {
    return Intl.message('Interval', name: 'interval', desc: '', args: []);
  }

  /// `{label} already exists. Please use a different name, or delete the existing item first and try again.`
  String existsTip(Object label) {
    return Intl.message(
      '$label already exists. Please use a different name, or delete the existing item first and try again.',
      name: 'existsTip',
      desc: '',
      args: [label],
    );
  }

  /// `{label} must be at most {max} characters`
  String maxLengthTip(Object label, Object max) {
    return Intl.message(
      '$label must be at most $max characters',
      name: 'maxLengthTip',
      desc: '',
      args: [label, max],
    );
  }

  /// `Single add`
  String get singleAdd {
    return Intl.message('Single add', name: 'singleAdd', desc: '', args: []);
  }

  /// `Batch add`
  String get batchAdd {
    return Intl.message('Batch add', name: 'batchAdd', desc: '', args: []);
  }

  /// `One item per line, or separated by commas`
  String get batchListInputTip {
    return Intl.message(
      'One item per line, or separated by commas',
      name: 'batchListInputTip',
      desc: '',
      args: [],
    );
  }

  /// `One entry per line: key, a space, then value`
  String get batchMapInputTip {
    return Intl.message(
      'One entry per line: key, a space, then value',
      name: 'batchMapInputTip',
      desc: '',
      args: [],
    );
  }

  /// `Single import`
  String get singleImport {
    return Intl.message(
      'Single import',
      name: 'singleImport',
      desc: '',
      args: [],
    );
  }

  /// `Batch import`
  String get batchImport {
    return Intl.message(
      'Batch import',
      name: 'batchImport',
      desc: '',
      args: [],
    );
  }

  /// `One URL per line`
  String get batchUrlInputTip {
    return Intl.message(
      'One URL per line',
      name: 'batchUrlInputTip',
      desc: '',
      args: [],
    );
  }

  /// `One link per line`
  String get batchLinkInputTip {
    return Intl.message(
      'One link per line',
      name: 'batchLinkInputTip',
      desc: '',
      args: [],
    );
  }

  /// `{count} to add, {skipped} skipped as existing`
  String batchPreviewTip(Object count, Object skipped) {
    return Intl.message(
      '$count to add, $skipped skipped as existing',
      name: 'batchPreviewTip',
      desc: '',
      args: [count, skipped],
    );
  }

  /// `Line {line}: {message}`
  String lineIssueTip(Object line, Object message) {
    return Intl.message(
      'Line $line: $message',
      name: 'lineIssueTip',
      desc: '',
      args: [line, message],
    );
  }

  /// `{label} must be a single item`
  String singleValueTip(Object label) {
    return Intl.message(
      '$label must be a single item',
      name: 'singleValueTip',
      desc: '',
      args: [label],
    );
  }

  /// `Are you sure you want to delete this {label}?`
  String deleteTip(Object label) {
    return Intl.message(
      'Are you sure you want to delete this $label?',
      name: 'deleteTip',
      desc: '',
      args: [label],
    );
  }

  /// `Are you sure you want to delete the selected {label}?`
  String deleteMultipTip(Object label) {
    return Intl.message(
      'Are you sure you want to delete the selected $label?',
      name: 'deleteMultipTip',
      desc: '',
      args: [label],
    );
  }

  /// `No {label} yet`
  String nullTip(Object label) {
    return Intl.message(
      'No $label yet',
      name: 'nullTip',
      desc: '',
      args: [label],
    );
  }

  /// `Color`
  String get color {
    return Intl.message('Color', name: 'color', desc: '', args: []);
  }

  /// `Unnamed`
  String get unnamed {
    return Intl.message('Unnamed', name: 'unnamed', desc: '', args: []);
  }

  /// `Import from file`
  String get importFile {
    return Intl.message(
      'Import from file',
      name: 'importFile',
      desc: '',
      args: [],
    );
  }

  /// `{label} details`
  String details(Object label) {
    return Intl.message(
      '$label details',
      name: 'details',
      desc: '',
      args: [label],
    );
  }

  /// `Process`
  String get process {
    return Intl.message('Process', name: 'process', desc: '', args: []);
  }

  /// `Host`
  String get host {
    return Intl.message('Host', name: 'host', desc: '', args: []);
  }

  /// `Destination`
  String get destination {
    return Intl.message('Destination', name: 'destination', desc: '', args: []);
  }

  /// `Destination GeoIP`
  String get destinationGeoIP {
    return Intl.message(
      'Destination GeoIP',
      name: 'destinationGeoIP',
      desc: '',
      args: [],
    );
  }

  /// `Destination IP ASN`
  String get destinationIPASN {
    return Intl.message(
      'Destination IP ASN',
      name: 'destinationIPASN',
      desc: '',
      args: [],
    );
  }

  /// `Special proxy`
  String get specialProxy {
    return Intl.message(
      'Special proxy',
      name: 'specialProxy',
      desc: '',
      args: [],
    );
  }

  /// `Special rules`
  String get specialRules {
    return Intl.message(
      'Special rules',
      name: 'specialRules',
      desc: '',
      args: [],
    );
  }

  /// `Remote destination`
  String get remoteDestination {
    return Intl.message(
      'Remote destination',
      name: 'remoteDestination',
      desc: '',
      args: [],
    );
  }

  /// `Log`
  String get log {
    return Intl.message('Log', name: 'log', desc: '', args: []);
  }

  /// `Connection`
  String get connection {
    return Intl.message('Connection', name: 'connection', desc: '', args: []);
  }

  /// `Request`
  String get request {
    return Intl.message('Request', name: 'request', desc: '', args: []);
  }

  /// `Connected`
  String get connected {
    return Intl.message('Connected', name: 'connected', desc: '', args: []);
  }

  /// `Disconnected`
  String get disconnected {
    return Intl.message(
      'Disconnected',
      name: 'disconnected',
      desc: '',
      args: [],
    );
  }

  /// `Connecting…`
  String get connecting {
    return Intl.message('Connecting…', name: 'connecting', desc: '', args: []);
  }

  /// `Disconnecting…`
  String get disconnecting {
    return Intl.message(
      'Disconnecting…',
      name: 'disconnecting',
      desc: '',
      args: [],
    );
  }

  /// `Connection failed`
  String get connectionFailed {
    return Intl.message(
      'Connection failed',
      name: 'connectionFailed',
      desc: '',
      args: [],
    );
  }

  /// `Exit`
  String get ipExit {
    return Intl.message('Exit', name: 'ipExit', desc: '', args: []);
  }

  /// `Are you sure you want to restart the core?`
  String get restartCoreTip {
    return Intl.message(
      'Are you sure you want to restart the core?',
      name: 'restartCoreTip',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to force restart the core?`
  String get forceRestartCoreTip {
    return Intl.message(
      'Are you sure you want to force restart the core?',
      name: 'forceRestartCoreTip',
      desc: '',
      args: [],
    );
  }

  /// `DNS hijacking`
  String get dnsHijacking {
    return Intl.message(
      'DNS hijacking',
      name: 'dnsHijacking',
      desc: '',
      args: [],
    );
  }

  /// `Core status`
  String get coreStatus {
    return Intl.message('Core status', name: 'coreStatus', desc: '', args: []);
  }

  /// `Append system DNS`
  String get appendSystemDns {
    return Intl.message(
      'Append system DNS',
      name: 'appendSystemDns',
      desc: '',
      args: [],
    );
  }

  /// `Edit rule`
  String get editRule {
    return Intl.message('Edit rule', name: 'editRule', desc: '', args: []);
  }

  /// `Quick actions`
  String get quickActions {
    return Intl.message(
      'Quick actions',
      name: 'quickActions',
      desc: '',
      args: [],
    );
  }

  /// `Block QUIC`
  String get rulePresetBlockQuic {
    return Intl.message(
      'Block QUIC',
      name: 'rulePresetBlockQuic',
      desc: '',
      args: [],
    );
  }

  /// `Block STUN`
  String get rulePresetBlockStun {
    return Intl.message(
      'Block STUN',
      name: 'rulePresetBlockStun',
      desc: '',
      args: [],
    );
  }

  /// `Block DNS over TLS`
  String get rulePresetBlockDot {
    return Intl.message(
      'Block DNS over TLS',
      name: 'rulePresetBlockDot',
      desc: '',
      args: [],
    );
  }

  /// `Block proxy loopback`
  String get rulePresetBlockLoopback {
    return Intl.message(
      'Block proxy loopback',
      name: 'rulePresetBlockLoopback',
      desc: '',
      args: [],
    );
  }

  /// `Apple and Microsoft direct`
  String get rulePresetSystemServicesDirect {
    return Intl.message(
      'Apple and Microsoft direct',
      name: 'rulePresetSystemServicesDirect',
      desc: '',
      args: [],
    );
  }

  /// `BitTorrent direct`
  String get rulePresetBittorrentDirect {
    return Intl.message(
      'BitTorrent direct',
      name: 'rulePresetBittorrentDirect',
      desc: '',
      args: [],
    );
  }

  /// `LAN direct`
  String get rulePresetLanDirect {
    return Intl.message(
      'LAN direct',
      name: 'rulePresetLanDirect',
      desc: '',
      args: [],
    );
  }

  /// `Clear all data? This deletes every profile, setting, and local data, then closes the app. It cannot be undone.`
  String get confirmClearAllData {
    return Intl.message(
      'Clear all data? This deletes every profile, setting, and local data, then closes the app. It cannot be undone.',
      name: 'confirmClearAllData',
      desc: '',
      args: [],
    );
  }

  /// `Loading…`
  String get loading {
    return Intl.message('Loading…', name: 'loading', desc: '', args: []);
  }

  /// `{count, plural, =1{1 year ago} other{{count} years ago}}`
  String yearsAgo(num count) {
    return Intl.plural(
      count,
      one: '1 year ago',
      other: '$count years ago',
      name: 'yearsAgo',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{1 month ago} other{{count} months ago}}`
  String monthsAgo(num count) {
    return Intl.plural(
      count,
      one: '1 month ago',
      other: '$count months ago',
      name: 'monthsAgo',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{1 day ago} other{{count} days ago}}`
  String daysAgo(num count) {
    return Intl.plural(
      count,
      one: '1 day ago',
      other: '$count days ago',
      name: 'daysAgo',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{1 hour ago} other{{count} hours ago}}`
  String hoursAgo(num count) {
    return Intl.plural(
      count,
      one: '1 hour ago',
      other: '$count hours ago',
      name: 'hoursAgo',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{1 minute ago} other{{count} minutes ago}}`
  String minutesAgo(num count) {
    return Intl.plural(
      count,
      one: '1 minute ago',
      other: '$count minutes ago',
      name: 'minutesAgo',
      desc: '',
      args: [count],
    );
  }

  /// `Just now`
  String get justNow {
    return Intl.message('Just now', name: 'justNow', desc: '', args: []);
  }

  /// `{count, plural, other{{count}y ago}}`
  String yearsAgoShort(num count) {
    return Intl.plural(
      count,
      other: '${count}y ago',
      name: 'yearsAgoShort',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, other{{count}mo ago}}`
  String monthsAgoShort(num count) {
    return Intl.plural(
      count,
      other: '${count}mo ago',
      name: 'monthsAgoShort',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, other{{count}d ago}}`
  String daysAgoShort(num count) {
    return Intl.plural(
      count,
      other: '${count}d ago',
      name: 'daysAgoShort',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, other{{count}h ago}}`
  String hoursAgoShort(num count) {
    return Intl.plural(
      count,
      other: '${count}h ago',
      name: 'hoursAgoShort',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, other{{count}m ago}}`
  String minutesAgoShort(num count) {
    return Intl.plural(
      count,
      other: '${count}m ago',
      name: 'minutesAgoShort',
      desc: '',
      args: [count],
    );
  }

  /// `Don't remind me again`
  String get noLongerRemind {
    return Intl.message(
      'Don\'t remind me again',
      name: 'noLongerRemind',
      desc: '',
      args: [],
    );
  }

  /// `Access control settings`
  String get accessControlSettings {
    return Intl.message(
      'Access control settings',
      name: 'accessControlSettings',
      desc: '',
      args: [],
    );
  }

  /// `Turn on`
  String get turnOn {
    return Intl.message('Turn on', name: 'turnOn', desc: '', args: []);
  }

  /// `Turn off`
  String get turnOff {
    return Intl.message('Turn off', name: 'turnOff', desc: '', args: []);
  }

  /// `VPN-related configuration change detected`
  String get vpnConfigChangeDetected {
    return Intl.message(
      'VPN-related configuration change detected',
      name: 'vpnConfigChangeDetected',
      desc: '',
      args: [],
    );
  }

  /// `Restart`
  String get restart {
    return Intl.message('Restart', name: 'restart', desc: '', args: []);
  }

  /// `Speed statistics`
  String get speedStatistics {
    return Intl.message(
      'Speed statistics',
      name: 'speedStatistics',
      desc: '',
      args: [],
    );
  }

  /// `This page has changes. Are you sure you want to reset?`
  String get resetPageChangesTip {
    return Intl.message(
      'This page has changes. Are you sure you want to reset?',
      name: 'resetPageChangesTip',
      desc: '',
      args: [],
    );
  }

  /// `Unknown network error. Please check the network connection and try again. If it still fails, check the logs.`
  String get unknownNetworkError {
    return Intl.message(
      'Unknown network error. Please check the network connection and try again. If it still fails, check the logs.',
      name: 'unknownNetworkError',
      desc: '',
      args: [],
    );
  }

  /// `This backup comes from a newer version of the app. Update the app before restoring it`
  String get backupFromNewerVersion {
    return Intl.message(
      'This backup comes from a newer version of the app. Update the app before restoring it',
      name: 'backupFromNewerVersion',
      desc: '',
      args: [],
    );
  }

  /// `The request timed out. Check your network or proxy, then try again`
  String get networkTimeoutError {
    return Intl.message(
      'The request timed out. Check your network or proxy, then try again',
      name: 'networkTimeoutError',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't resolve the server address. Check that the URL is correct and DNS is working`
  String get networkHostLookupError {
    return Intl.message(
      'Couldn\'t resolve the server address. Check that the URL is correct and DNS is working',
      name: 'networkHostLookupError',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't connect to the server. Check your network connection or proxy settings`
  String get networkConnectionError {
    return Intl.message(
      'Couldn\'t connect to the server. Check your network connection or proxy settings',
      name: 'networkConnectionError',
      desc: '',
      args: [],
    );
  }

  /// `Secure connection failed. The server's certificate may be invalid, or the connection is being intercepted. Please check that the link is correct and the system time is accurate, then try again.`
  String get networkTlsError {
    return Intl.message(
      'Secure connection failed. The server\'s certificate may be invalid, or the connection is being intercepted. Please check that the link is correct and the system time is accurate, then try again.',
      name: 'networkTlsError',
      desc: '',
      args: [],
    );
  }

  /// `The request was cancelled`
  String get networkCancelledError {
    return Intl.message(
      'The request was cancelled',
      name: 'networkCancelledError',
      desc: '',
      args: [],
    );
  }

  /// `The server denied access (HTTP {code}). The link may have expired, or the credentials are wrong`
  String networkAccessDeniedError(Object code) {
    return Intl.message(
      'The server denied access (HTTP $code). The link may have expired, or the credentials are wrong',
      name: 'networkAccessDeniedError',
      desc: '',
      args: [code],
    );
  }

  /// `Nothing was found at this address (HTTP {code}). Check that the URL is correct`
  String networkNotFoundError(Object code) {
    return Intl.message(
      'Nothing was found at this address (HTTP $code). Check that the URL is correct',
      name: 'networkNotFoundError',
      desc: '',
      args: [code],
    );
  }

  /// `Too many requests (HTTP 429). Wait a moment and try again`
  String get networkRateLimitedError {
    return Intl.message(
      'Too many requests (HTTP 429). Wait a moment and try again',
      name: 'networkRateLimitedError',
      desc: '',
      args: [],
    );
  }

  /// `The server ran into a problem (HTTP {code}). Try again later`
  String networkServerError(Object code) {
    return Intl.message(
      'The server ran into a problem (HTTP $code). Try again later',
      name: 'networkServerError',
      desc: '',
      args: [code],
    );
  }

  /// `The server rejected the request (HTTP {code}). Please check that the link and credentials are correct, then try again.`
  String networkBadResponseError(Object code) {
    return Intl.message(
      'The server rejected the request (HTTP $code). Please check that the link and credentials are correct, then try again.',
      name: 'networkBadResponseError',
      desc: '',
      args: [code],
    );
  }

  /// `Network request failed: {detail}`
  String networkRequestFailed(Object detail) {
    return Intl.message(
      'Network request failed: $detail',
      name: 'networkRequestFailed',
      desc: '',
      args: [detail],
    );
  }

  /// `Invalid backup file. Please choose a backup file exported by this app and try again.`
  String get invalidBackupFile {
    return Intl.message(
      'Invalid backup file. Please choose a backup file exported by this app and try again.',
      name: 'invalidBackupFile',
      desc: '',
      args: [],
    );
  }

  /// `Prune cache`
  String get pruneCache {
    return Intl.message('Prune cache', name: 'pruneCache', desc: '', args: []);
  }

  /// `Backup and restore`
  String get backupAndRestore {
    return Intl.message(
      'Backup and restore',
      name: 'backupAndRestore',
      desc: '',
      args: [],
    );
  }

  /// `Restore`
  String get restore {
    return Intl.message('Restore', name: 'restore', desc: '', args: []);
  }

  /// `Restore successful`
  String get restoreSuccess {
    return Intl.message(
      'Restore successful',
      name: 'restoreSuccess',
      desc: '',
      args: [],
    );
  }

  /// `{count} custom profiles were converted to regular profiles (their effects are baked into the profile file)`
  String restoreConvertedProfiles(Object count) {
    return Intl.message(
      '$count custom profiles were converted to regular profiles (their effects are baked into the profile file)',
      name: 'restoreConvertedProfiles',
      desc: '',
      args: [count],
    );
  }

  /// `Could not convert: {names}. They were kept unchanged and not applied.`
  String restoreUnconvertedProfiles(Object names) {
    return Intl.message(
      'Could not convert: $names. They were kept unchanged and not applied.',
      name: 'restoreUnconvertedProfiles',
      desc: '',
      args: [names],
    );
  }

  /// `Restore default settings`
  String get resetSettings {
    return Intl.message(
      'Restore default settings',
      name: 'resetSettings',
      desc: '',
      args: [],
    );
  }

  /// `Restore defaults`
  String get restoreDefaults {
    return Intl.message(
      'Restore defaults',
      name: 'restoreDefaults',
      desc: '',
      args: [],
    );
  }

  /// `All settings will be restored to their defaults (the tuned factory defaults).`
  String get resetSettingsDesc {
    return Intl.message(
      'All settings will be restored to their defaults (the tuned factory defaults).',
      name: 'resetSettingsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Subscriptions, profiles, and account data will not be affected.`
  String get resetSettingsDataDesc {
    return Intl.message(
      'Subscriptions, profiles, and account data will not be affected.',
      name: 'resetSettingsDataDesc',
      desc: '',
      args: [],
    );
  }

  /// `The current connection will be disconnected and reconnected with the default settings.`
  String get resetSettingsReconnectDesc {
    return Intl.message(
      'The current connection will be disconnected and reconnected with the default settings.',
      name: 'resetSettingsReconnectDesc',
      desc: '',
      args: [],
    );
  }

  /// `Default settings restored`
  String get resetSettingsDone {
    return Intl.message(
      'Default settings restored',
      name: 'resetSettingsDone',
      desc: '',
      args: [],
    );
  }

  /// `Restore profiles only`
  String get restoreOnlyConfig {
    return Intl.message(
      'Restore profiles only',
      name: 'restoreOnlyConfig',
      desc: '',
      args: [],
    );
  }

  /// `Restore all data`
  String get restoreAllData {
    return Intl.message(
      'Restore all data',
      name: 'restoreAllData',
      desc: '',
      args: [],
    );
  }

  /// `Deleted "{label}"`
  String profileDeleted(Object label) {
    return Intl.message(
      'Deleted "$label"',
      name: 'profileDeleted',
      desc: '',
      args: [label],
    );
  }

  /// `Restoring overwrites the current profiles with the ones in the backup. Overwritten profiles cannot be recovered. A snapshot of the current data is saved first so you can roll back. Continue?`
  String get restoreOverwriteProfilesTip {
    return Intl.message(
      'Restoring overwrites the current profiles with the ones in the backup. Overwritten profiles cannot be recovered. A snapshot of the current data is saved first so you can roll back. Continue?',
      name: 'restoreOverwriteProfilesTip',
      desc: '',
      args: [],
    );
  }

  /// `Restoring overwrites all current data — profiles and settings — with the backup. Overwritten data cannot be recovered. A snapshot of the current data is saved first so you can roll back. Continue?`
  String get restoreOverwriteAllTip {
    return Intl.message(
      'Restoring overwrites all current data — profiles and settings — with the backup. Overwritten data cannot be recovered. A snapshot of the current data is saved first so you can roll back. Continue?',
      name: 'restoreOverwriteAllTip',
      desc: '',
      args: [],
    );
  }

  /// `A pre-restore snapshot was saved to {path}.`
  String restoreSnapshotSaved(Object path) {
    return Intl.message(
      'A pre-restore snapshot was saved to $path.',
      name: 'restoreSnapshotSaved',
      desc: '',
      args: [path],
    );
  }

  /// `Prune orphaned cache files that no profile or provider references? Referenced files are kept.`
  String get pruneCacheTip {
    return Intl.message(
      'Prune orphaned cache files that no profile or provider references? Referenced files are kept.',
      name: 'pruneCacheTip',
      desc: '',
      args: [],
    );
  }

  /// `Pruned {count} cache files.`
  String pruneCacheDone(Object count) {
    return Intl.message(
      'Pruned $count cache files.',
      name: 'pruneCacheDone',
      desc: '',
      args: [count],
    );
  }

  /// `Delete {count} excluded SSIDs?`
  String deleteSsidsTip(Object count) {
    return Intl.message(
      'Delete $count excluded SSIDs?',
      name: 'deleteSsidsTip',
      desc: '',
      args: [count],
    );
  }

  /// `Add profile`
  String get addProfile {
    return Intl.message('Add profile', name: 'addProfile', desc: '', args: []);
  }

  /// `Delay test`
  String get delayTest {
    return Intl.message('Delay test', name: 'delayTest', desc: '', args: []);
  }

  /// `Are you sure you want to exit the current window?`
  String get confirmExitWindow {
    return Intl.message(
      'Are you sure you want to exit the current window?',
      name: 'confirmExitWindow',
      desc: '',
      args: [],
    );
  }

  /// `Optional`
  String get optional {
    return Intl.message('Optional', name: 'optional', desc: '', args: []);
  }

  /// `Max failures`
  String get maxFailedTimes {
    return Intl.message(
      'Max failures',
      name: 'maxFailedTimes',
      desc: '',
      args: [],
    );
  }

  /// `Exclude filter`
  String get excludeFilter {
    return Intl.message(
      'Exclude filter',
      name: 'excludeFilter',
      desc: '',
      args: [],
    );
  }

  /// `Expected status`
  String get expectedStatus {
    return Intl.message(
      'Expected status',
      name: 'expectedStatus',
      desc: '',
      args: [],
    );
  }

  /// `Strategy`
  String get strategy {
    return Intl.message('Strategy', name: 'strategy', desc: '', args: []);
  }

  /// `Tolerance`
  String get tolerance {
    return Intl.message('Tolerance', name: 'tolerance', desc: '', args: []);
  }

  /// `Helper service unavailable; TUN mode cannot be enabled. Reinstall Vessel to restore it.`
  String get helperCorruptTip {
    return Intl.message(
      'Helper service unavailable; TUN mode cannot be enabled. Reinstall Vessel to restore it.',
      name: 'helperCorruptTip',
      desc: '',
      args: [],
    );
  }

  /// `TUN could not be authorized, so it was turned off. Please reopen the app as administrator, then turn the TUN on again.`
  String get tunAuthorizationFailed {
    return Intl.message(
      'TUN could not be authorized, so it was turned off. Please reopen the app as administrator, then turn the TUN on again.',
      name: 'tunAuthorizationFailed',
      desc: '',
      args: [],
    );
  }

  /// `Enter your password for sudo`
  String get sudoPasswordTitle {
    return Intl.message(
      'Enter your password for sudo',
      name: 'sudoPasswordTitle',
      desc: '',
      args: [],
    );
  }

  /// `Windows refused to run VesselCore.exe (error {code}). An app control policy such as Smart App Control or AppLocker blocks unsigned programs; allow Vessel in that policy or turn it off, then try again.`
  String coreBlockedByPolicyTip(Object code) {
    return Intl.message(
      'Windows refused to run VesselCore.exe (error $code). An app control policy such as Smart App Control or AppLocker blocks unsigned programs; allow Vessel in that policy or turn it off, then try again.',
      name: 'coreBlockedByPolicyTip',
      desc: '',
      args: [code],
    );
  }

  /// `Windows Smart App Control blocked VesselCore.exe because it is not signed. Open Windows Security → App & browser control → Smart App Control settings, choose Off, then start Vessel again. Smart App Control cannot be turned back on without reinstalling Windows.`
  String get coreBlockedBySmartAppControlTip {
    return Intl.message(
      'Windows Smart App Control blocked VesselCore.exe because it is not signed. Open Windows Security → App & browser control → Smart App Control settings, choose Off, then start Vessel again. Smart App Control cannot be turned back on without reinstalling Windows.',
      name: 'coreBlockedBySmartAppControlTip',
      desc: '',
      args: [],
    );
  }

  /// `Disable UDP`
  String get disableUDP {
    return Intl.message('Disable UDP', name: 'disableUDP', desc: '', args: []);
  }

  /// `Enter the rule content`
  String get inputRuleContent {
    return Intl.message(
      'Enter the rule content',
      name: 'inputRuleContent',
      desc: '',
      args: [],
    );
  }

  /// `Split strategy`
  String get splitStrategy {
    return Intl.message(
      'Split strategy',
      name: 'splitStrategy',
      desc: '',
      args: [],
    );
  }

  /// `Don't resolve hostname`
  String get noResolveHostname {
    return Intl.message(
      'Don\'t resolve hostname',
      name: 'noResolveHostname',
      desc: '',
      args: [],
    );
  }

  /// `Match source IP`
  String get matchSourceIp {
    return Intl.message(
      'Match source IP',
      name: 'matchSourceIp',
      desc: '',
      args: [],
    );
  }

  /// `Basic info`
  String get basicInfo {
    return Intl.message('Basic info', name: 'basicInfo', desc: '', args: []);
  }

  /// `Additional parameters`
  String get additionalParameters {
    return Intl.message(
      'Additional parameters',
      name: 'additionalParameters',
      desc: '',
      args: [],
    );
  }

  /// `Proxy type`
  String get proxyType {
    return Intl.message('Proxy type', name: 'proxyType', desc: '', args: []);
  }

  /// `Icon records`
  String get iconRecords {
    return Intl.message(
      'Icon records',
      name: 'iconRecords',
      desc: '',
      args: [],
    );
  }

  /// `Custom`
  String get custom {
    return Intl.message('Custom', name: 'custom', desc: '', args: []);
  }

  /// `Match the full domain`
  String get ruleActionDomainDesc {
    return Intl.message(
      'Match the full domain',
      name: 'ruleActionDomainDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match a domain suffix`
  String get ruleActionDomainSuffixDesc {
    return Intl.message(
      'Match a domain suffix',
      name: 'ruleActionDomainSuffixDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match a domain keyword`
  String get ruleActionDomainKeywordDesc {
    return Intl.message(
      'Match a domain keyword',
      name: 'ruleActionDomainKeywordDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match a domain regex`
  String get ruleActionDomainRegexDesc {
    return Intl.message(
      'Match a domain regex',
      name: 'ruleActionDomainRegexDesc',
      desc: '',
      args: [],
    );
  }

  /// `Wildcard match; only * and ? are supported`
  String get ruleActionDomainWildcardDesc {
    return Intl.message(
      'Wildcard match; only * and ? are supported',
      name: 'ruleActionDomainWildcardDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match domains in Geosite`
  String get ruleActionGeositeDesc {
    return Intl.message(
      'Match domains in Geosite',
      name: 'ruleActionGeositeDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match an IP address range`
  String get ruleActionIpCidrDesc {
    return Intl.message(
      'Match an IP address range',
      name: 'ruleActionIpCidrDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match an IP address range; IP-CIDR6 is just an alias`
  String get ruleActionIpCidr6Desc {
    return Intl.message(
      'Match an IP address range; IP-CIDR6 is just an alias',
      name: 'ruleActionIpCidr6Desc',
      desc: '',
      args: [],
    );
  }

  /// `Match an IP suffix range`
  String get ruleActionIpSuffixDesc {
    return Intl.message(
      'Match an IP suffix range',
      name: 'ruleActionIpSuffixDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the IP's ASN`
  String get ruleActionIpAsnDesc {
    return Intl.message(
      'Match the IP\'s ASN',
      name: 'ruleActionIpAsnDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the IP's country code`
  String get ruleActionGeoipDesc {
    return Intl.message(
      'Match the IP\'s country code',
      name: 'ruleActionGeoipDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the source IP's country code`
  String get ruleActionSrcGeoipDesc {
    return Intl.message(
      'Match the source IP\'s country code',
      name: 'ruleActionSrcGeoipDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the source IP's ASN`
  String get ruleActionSrcIpAsnDesc {
    return Intl.message(
      'Match the source IP\'s ASN',
      name: 'ruleActionSrcIpAsnDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match a source IP address range`
  String get ruleActionSrcIpCidrDesc {
    return Intl.message(
      'Match a source IP address range',
      name: 'ruleActionSrcIpCidrDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match a source IP suffix range`
  String get ruleActionSrcIpSuffixDesc {
    return Intl.message(
      'Match a source IP suffix range',
      name: 'ruleActionSrcIpSuffixDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the destination port range`
  String get ruleActionDstPortDesc {
    return Intl.message(
      'Match the destination port range',
      name: 'ruleActionDstPortDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the source port range`
  String get ruleActionSrcPortDesc {
    return Intl.message(
      'Match the source port range',
      name: 'ruleActionSrcPortDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the inbound port`
  String get ruleActionInPortDesc {
    return Intl.message(
      'Match the inbound port',
      name: 'ruleActionInPortDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the inbound type`
  String get ruleActionInTypeDesc {
    return Intl.message(
      'Match the inbound type',
      name: 'ruleActionInTypeDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the inbound username; separate multiple usernames with /`
  String get ruleActionInUserDesc {
    return Intl.message(
      'Match the inbound username; separate multiple usernames with /',
      name: 'ruleActionInUserDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the inbound name`
  String get ruleActionInNameDesc {
    return Intl.message(
      'Match the inbound name',
      name: 'ruleActionInNameDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the rematch name; separate multiple names with /`
  String get ruleActionRematchNameDesc {
    return Intl.message(
      'Match the rematch name; separate multiple names with /',
      name: 'ruleActionRematchNameDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match by the full process path`
  String get ruleActionProcessPathDesc {
    return Intl.message(
      'Match by the full process path',
      name: 'ruleActionProcessPathDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match by process path regex`
  String get ruleActionProcessPathRegexDesc {
    return Intl.message(
      'Match by process path regex',
      name: 'ruleActionProcessPathRegexDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match by process path wildcard; only * and ? are supported`
  String get ruleActionProcessPathWildcardDesc {
    return Intl.message(
      'Match by process path wildcard; only * and ? are supported',
      name: 'ruleActionProcessPathWildcardDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match by process name; matches the package name on Android`
  String get ruleActionProcessNameDesc {
    return Intl.message(
      'Match by process name; matches the package name on Android',
      name: 'ruleActionProcessNameDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match by process name regex; matches the package name on Android`
  String get ruleActionProcessNameRegexDesc {
    return Intl.message(
      'Match by process name regex; matches the package name on Android',
      name: 'ruleActionProcessNameRegexDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match by process name wildcard; only * and ? are supported`
  String get ruleActionProcessNameWildcardDesc {
    return Intl.message(
      'Match by process name wildcard; only * and ? are supported',
      name: 'ruleActionProcessNameWildcardDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the Linux user ID`
  String get ruleActionUidDesc {
    return Intl.message(
      'Match the Linux user ID',
      name: 'ruleActionUidDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match TCP or UDP`
  String get ruleActionNetworkDesc {
    return Intl.message(
      'Match TCP or UDP',
      name: 'ruleActionNetworkDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the DSCP mark (tproxy UDP inbound only)`
  String get ruleActionDscpDesc {
    return Intl.message(
      'Match the DSCP mark (tproxy UDP inbound only)',
      name: 'ruleActionDscpDesc',
      desc: '',
      args: [],
    );
  }

  /// `Reference a rule set; requires rule-providers`
  String get ruleActionRuleSetDesc {
    return Intl.message(
      'Reference a rule set; requires rule-providers',
      name: 'ruleActionRuleSetDesc',
      desc: '',
      args: [],
    );
  }

  /// `Logical rule AND`
  String get ruleActionAndDesc {
    return Intl.message(
      'Logical rule AND',
      name: 'ruleActionAndDesc',
      desc: '',
      args: [],
    );
  }

  /// `Logical rule OR`
  String get ruleActionOrDesc {
    return Intl.message(
      'Logical rule OR',
      name: 'ruleActionOrDesc',
      desc: '',
      args: [],
    );
  }

  /// `Logical rule NOT`
  String get ruleActionNotDesc {
    return Intl.message(
      'Logical rule NOT',
      name: 'ruleActionNotDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match into a sub-rule; mind the parentheses`
  String get ruleActionSubRuleDesc {
    return Intl.message(
      'Match into a sub-rule; mind the parentheses',
      name: 'ruleActionSubRuleDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match all requests, no conditions needed`
  String get ruleActionMatchDesc {
    return Intl.message(
      'Match all requests, no conditions needed',
      name: 'ruleActionMatchDesc',
      desc: '',
      args: [],
    );
  }

  /// `Split strategy cannot be empty`
  String get splitStrategyNotEmpty {
    return Intl.message(
      'Split strategy cannot be empty',
      name: 'splitStrategyNotEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Timeout`
  String get timeout {
    return Intl.message('Timeout', name: 'timeout', desc: '', args: []);
  }

  /// `Failed`
  String get delayFailed {
    return Intl.message('Failed', name: 'delayFailed', desc: '', args: []);
  }

  /// `last {count}`
  String delayStabilityRecent(Object count) {
    return Intl.message(
      'last $count',
      name: 'delayStabilityRecent',
      desc: '',
      args: [count],
    );
  }

  /// ` · {count} failed`
  String delayStabilityFailures(Object count) {
    return Intl.message(
      ' · $count failed',
      name: 'delayStabilityFailures',
      desc: '',
      args: [count],
    );
  }

  /// `Speed test`
  String get speedTest {
    return Intl.message('Speed test', name: 'speedTest', desc: '', args: []);
  }

  /// `Testing…`
  String get speedTesting {
    return Intl.message('Testing…', name: 'speedTesting', desc: '', args: []);
  }

  /// `↓ {mbps} Mbps · single connection`
  String speedTestReading(Object mbps) {
    return Intl.message(
      '↓ $mbps Mbps · single connection',
      name: 'speedTestReading',
      desc: '',
      args: [mbps],
    );
  }

  /// `Can't measure`
  String get speedTestUnmeasurable {
    return Intl.message(
      'Can\'t measure',
      name: 'speedTestUnmeasurable',
      desc: '',
      args: [],
    );
  }

  /// `A speed test downloads about 20–100 MB through this node. On a mobile network, mind your data plan.`
  String get speedTestTrafficNotice {
    return Intl.message(
      'A speed test downloads about 20–100 MB through this node. On a mobile network, mind your data plan.',
      name: 'speedTestTrafficNotice',
      desc: '',
      args: [],
    );
  }

  /// `Speed test is unavailable under the sing-box core`
  String get speedTestUnavailableUnderSingBox {
    return Intl.message(
      'Speed test is unavailable under the sing-box core',
      name: 'speedTestUnavailableUnderSingBox',
      desc: '',
      args: [],
    );
  }

  /// `{subRule} is an invalid SUB_RULE`
  String invalidSubRule(Object subRule) {
    return Intl.message(
      '$subRule is an invalid SUB_RULE',
      name: 'invalidSubRule',
      desc: '',
      args: [subRule],
    );
  }

  /// `{target} is an invalid policy`
  String invalidPolicy(Object target) {
    return Intl.message(
      '$target is an invalid policy',
      name: 'invalidPolicy',
      desc: '',
      args: [target],
    );
  }

  /// `{ruleSet} is an invalid rule set`
  String invalidRuleSet(Object ruleSet) {
    return Intl.message(
      '$ruleSet is an invalid rule set',
      name: 'invalidRuleSet',
      desc: '',
      args: [ruleSet],
    );
  }

  /// `Only tcp or udp is supported`
  String get invalidNetworkContent {
    return Intl.message(
      'Only tcp or udp is supported',
      name: 'invalidNetworkContent',
      desc: '',
      args: [],
    );
  }

  /// `Enter numbers or ranges such as 80 or 8000-9000, separated by /`
  String get invalidRangeContent {
    return Intl.message(
      'Enter numbers or ranges such as 80 or 8000-9000, separated by /',
      name: 'invalidRangeContent',
      desc: '',
      args: [],
    );
  }

  /// `A DSCP mark cannot exceed 63`
  String get invalidDscpContent {
    return Intl.message(
      'A DSCP mark cannot exceed 63',
      name: 'invalidDscpContent',
      desc: '',
      args: [],
    );
  }

  /// `Enter an IP range in CIDR form such as 192.168.0.0/16`
  String get invalidCidrContent {
    return Intl.message(
      'Enter an IP range in CIDR form such as 192.168.0.0/16',
      name: 'invalidCidrContent',
      desc: '',
      args: [],
    );
  }

  /// `Enter an address and port such as 0.0.0.0:1053`
  String get invalidListenContent {
    return Intl.message(
      'Enter an address and port such as 0.0.0.0:1053',
      name: 'invalidListenContent',
      desc: '',
      args: [],
    );
  }

  /// `Location permission required`
  String get locationPermissionRequired {
    return Intl.message(
      'Location permission required',
      name: 'locationPermissionRequired',
      desc: '',
      args: [],
    );
  }

  /// `1. Open System Settings > Privacy & Security\n2. Choose Location Services\n3. Find and check {appName} in the list\n\nWhen you are done, return to the app to continue. Thank you for your cooperation.`
  String locationPermissionGuide(Object appName) {
    return Intl.message(
      '1. Open System Settings > Privacy & Security\n2. Choose Location Services\n3. Find and check $appName in the list\n\nWhen you are done, return to the app to continue. Thank you for your cooperation.',
      name: 'locationPermissionGuide',
      desc: '',
      args: [appName],
    );
  }

  /// `Prerequisites`
  String get prerequisites {
    return Intl.message(
      'Prerequisites',
      name: 'prerequisites',
      desc: '',
      args: [],
    );
  }

  /// `Ignore battery optimization`
  String get ignoreBatteryOptimization {
    return Intl.message(
      'Ignore battery optimization',
      name: 'ignoreBatteryOptimization',
      desc: '',
      args: [],
    );
  }

  /// `Ignore battery optimization keeps the app running in the background.`
  String get batteryOptimizationDesc {
    return Intl.message(
      'Ignore battery optimization keeps the app running in the background.',
      name: 'batteryOptimizationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Location permission`
  String get locationPermission {
    return Intl.message(
      'Location permission',
      name: 'locationPermission',
      desc: '',
      args: [],
    );
  }

  /// `The system requires location permission to read the Wi-Fi name. On Android choose "Allow all the time", otherwise the Wi-Fi name cannot be read while the app is in the background.`
  String get locationPermissionDesc {
    return Intl.message(
      'The system requires location permission to read the Wi-Fi name. On Android choose "Allow all the time", otherwise the Wi-Fi name cannot be read while the app is in the background.',
      name: 'locationPermissionDesc',
      desc: '',
      args: [],
    );
  }

  /// `Exclude SSIDs`
  String get excludeSsids {
    return Intl.message(
      'Exclude SSIDs',
      name: 'excludeSsids',
      desc: '',
      args: [],
    );
  }

  /// `When connected to Wi-Fi with an excluded SSID, the app's running state switches automatically.`
  String get excludeSsidsDesc {
    return Intl.message(
      'When connected to Wi-Fi with an excluded SSID, the app\'s running state switches automatically.',
      name: 'excludeSsidsDesc',
      desc: '',
      args: [],
    );
  }

  /// `SSIDs are empty`
  String get ssidsEmpty {
    return Intl.message(
      'SSIDs are empty',
      name: 'ssidsEmpty',
      desc: '',
      args: [],
    );
  }

  /// `On demand`
  String get onDemand {
    return Intl.message('On demand', name: 'onDemand', desc: '', args: []);
  }

  /// `Location permission was denied, so the current Wi-Fi name cannot be read. Please enable location permission manually in system settings.`
  String get locationPermissionDeniedMessage {
    return Intl.message(
      'Location permission was denied, so the current Wi-Fi name cannot be read. Please enable location permission manually in system settings.',
      name: 'locationPermissionDeniedMessage',
      desc: '',
      args: [],
    );
  }

  /// `Add SSID`
  String get addSsid {
    return Intl.message('Add SSID', name: 'addSsid', desc: '', args: []);
  }

  /// `Edit SSID`
  String get editSsid {
    return Intl.message('Edit SSID', name: 'editSsid', desc: '', args: []);
  }

  /// `Authorized`
  String get authorized {
    return Intl.message('Authorized', name: 'authorized', desc: '', args: []);
  }

  /// `Tap to authorize`
  String get tapToAuthorize {
    return Intl.message(
      'Tap to authorize',
      name: 'tapToAuthorize',
      desc: '',
      args: [],
    );
  }

  /// `Suspended…`
  String get suspended {
    return Intl.message('Suspended…', name: 'suspended', desc: '', args: []);
  }

  /// `Auto-update interval`
  String get resourceUpdateInterval {
    return Intl.message(
      'Auto-update interval',
      name: 'resourceUpdateInterval',
      desc: '',
      args: [],
    );
  }

  /// `The auto-update interval must be greater than 0`
  String get resourceUpdateIntervalTip {
    return Intl.message(
      'The auto-update interval must be greater than 0',
      name: 'resourceUpdateIntervalTip',
      desc: '',
      args: [],
    );
  }

  /// `hours`
  String get hours {
    return Intl.message('hours', name: 'hours', desc: '', args: []);
  }

  /// `minutes`
  String get minutes {
    return Intl.message('minutes', name: 'minutes', desc: '', args: []);
  }

  /// `Geo`
  String get geoResources {
    return Intl.message('Geo', name: 'geoResources', desc: '', args: []);
  }

  /// `{name} is already up to date`
  String geoSkipped(Object name) {
    return Intl.message(
      '$name is already up to date',
      name: 'geoSkipped',
      desc: '',
      args: [name],
    );
  }

  /// `{name} updated`
  String geoUpdated(Object name) {
    return Intl.message(
      '$name updated',
      name: 'geoUpdated',
      desc: '',
      args: [name],
    );
  }

  /// `{count, plural, =1{1 second} other{{count} seconds}}`
  String secondsCount(num count) {
    return Intl.plural(
      count,
      one: '1 second',
      other: '$count seconds',
      name: 'secondsCount',
      desc: '',
      args: [count],
    );
  }

  /// `Breaking changes`
  String get changelogBreaking {
    return Intl.message(
      'Breaking changes',
      name: 'changelogBreaking',
      desc: '',
      args: [],
    );
  }

  /// `New features`
  String get changelogFeatures {
    return Intl.message(
      'New features',
      name: 'changelogFeatures',
      desc: '',
      args: [],
    );
  }

  /// `Bug fixes`
  String get changelogFixes {
    return Intl.message(
      'Bug fixes',
      name: 'changelogFixes',
      desc: '',
      args: [],
    );
  }

  /// `Performance`
  String get changelogPerformance {
    return Intl.message(
      'Performance',
      name: 'changelogPerformance',
      desc: '',
      args: [],
    );
  }

  /// `Reverts`
  String get changelogReverts {
    return Intl.message(
      'Reverts',
      name: 'changelogReverts',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get close {
    return Intl.message('Close', name: 'close', desc: '', args: []);
  }

  /// `Back`
  String get back {
    return Intl.message('Back', name: 'back', desc: '', args: []);
  }

  /// `Minimize`
  String get minimize {
    return Intl.message('Minimize', name: 'minimize', desc: '', args: []);
  }

  /// `Maximize`
  String get maximize {
    return Intl.message('Maximize', name: 'maximize', desc: '', args: []);
  }

  /// `Restore down`
  String get unmaximize {
    return Intl.message('Restore down', name: 'unmaximize', desc: '', args: []);
  }

  /// `Pin window`
  String get pinWindow {
    return Intl.message('Pin window', name: 'pinWindow', desc: '', args: []);
  }

  /// `Unpin window`
  String get unpinWindow {
    return Intl.message(
      'Unpin window',
      name: 'unpinWindow',
      desc: '',
      args: [],
    );
  }

  /// `Exit full screen`
  String get exitFullScreen {
    return Intl.message(
      'Exit full screen',
      name: 'exitFullScreen',
      desc: '',
      args: [],
    );
  }

  /// `Flashlight`
  String get torch {
    return Intl.message('Flashlight', name: 'torch', desc: '', args: []);
  }

  /// `Choose from album`
  String get pickFromAlbum {
    return Intl.message(
      'Choose from album',
      name: 'pickFromAlbum',
      desc: '',
      args: [],
    );
  }

  /// `Close connections`
  String get closeConnections {
    return Intl.message(
      'Close connections',
      name: 'closeConnections',
      desc: '',
      args: [],
    );
  }

  /// `Expand`
  String get showMore {
    return Intl.message('Expand', name: 'showMore', desc: '', args: []);
  }

  /// `Collapse`
  String get showLess {
    return Intl.message('Collapse', name: 'showLess', desc: '', args: []);
  }

  /// `Previous match`
  String get previousMatch {
    return Intl.message(
      'Previous match',
      name: 'previousMatch',
      desc: '',
      args: [],
    );
  }

  /// `Next match`
  String get nextMatch {
    return Intl.message('Next match', name: 'nextMatch', desc: '', args: []);
  }

  /// `Clear search`
  String get clearSearch {
    return Intl.message(
      'Clear search',
      name: 'clearSearch',
      desc: '',
      args: [],
    );
  }

  /// `No matching results`
  String get noSearchResults {
    return Intl.message(
      'No matching results',
      name: 'noSearchResults',
      desc: '',
      args: [],
    );
  }

  /// `Show password`
  String get showPassword {
    return Intl.message(
      'Show password',
      name: 'showPassword',
      desc: '',
      args: [],
    );
  }

  /// `Hide password`
  String get hidePassword {
    return Intl.message(
      'Hide password',
      name: 'hidePassword',
      desc: '',
      args: [],
    );
  }

  /// `Authorize`
  String get authorize {
    return Intl.message('Authorize', name: 'authorize', desc: '', args: []);
  }

  /// `App list permission required`
  String get installedAppsPermissionRequired {
    return Intl.message(
      'App list permission required',
      name: 'installedAppsPermissionRequired',
      desc: '',
      args: [],
    );
  }

  /// `This system hides the installed app list until the permission is granted. Authorize it to configure the per-app proxy.`
  String get installedAppsPermissionDesc {
    return Intl.message(
      'This system hides the installed app list until the permission is granted. Authorize it to configure the per-app proxy.',
      name: 'installedAppsPermissionDesc',
      desc: '',
      args: [],
    );
  }

  /// `The app list permission was denied, so installed apps cannot be listed. Please grant it manually in system settings.`
  String get installedAppsPermissionDeniedMessage {
    return Intl.message(
      'The app list permission was denied, so installed apps cannot be listed. Please grant it manually in system settings.',
      name: 'installedAppsPermissionDeniedMessage',
      desc: '',
      args: [],
    );
  }

  /// `Outbound IP`
  String get outboundIp {
    return Intl.message('Outbound IP', name: 'outboundIp', desc: '', args: []);
  }

  /// `IP address`
  String get ipAddress {
    return Intl.message('IP address', name: 'ipAddress', desc: '', args: []);
  }

  /// `Level`
  String get ipQualityLevel {
    return Intl.message('Level', name: 'ipQualityLevel', desc: '', args: []);
  }

  /// `Good`
  String get ipQualityGood {
    return Intl.message('Good', name: 'ipQualityGood', desc: '', args: []);
  }

  /// `Normal`
  String get ipQualityNormal {
    return Intl.message('Normal', name: 'ipQualityNormal', desc: '', args: []);
  }

  /// `Risky`
  String get ipQualityRisky {
    return Intl.message('Risky', name: 'ipQualityRisky', desc: '', args: []);
  }

  /// `Type`
  String get ipType {
    return Intl.message('Type', name: 'ipType', desc: '', args: []);
  }

  /// `Residential`
  String get ipTypeResidential {
    return Intl.message(
      'Residential',
      name: 'ipTypeResidential',
      desc: '',
      args: [],
    );
  }

  /// `Mobile network`
  String get ipTypeMobile {
    return Intl.message(
      'Mobile network',
      name: 'ipTypeMobile',
      desc: '',
      args: [],
    );
  }

  /// `Business`
  String get ipTypeBusiness {
    return Intl.message('Business', name: 'ipTypeBusiness', desc: '', args: []);
  }

  /// `Data center`
  String get ipTypeHosting {
    return Intl.message(
      'Data center',
      name: 'ipTypeHosting',
      desc: '',
      args: [],
    );
  }

  /// `Flags`
  String get ipFlags {
    return Intl.message('Flags', name: 'ipFlags', desc: '', args: []);
  }

  /// `Proxy`
  String get ipFlagProxy {
    return Intl.message('Proxy', name: 'ipFlagProxy', desc: '', args: []);
  }

  /// `VPN`
  String get ipFlagVpn {
    return Intl.message('VPN', name: 'ipFlagVpn', desc: '', args: []);
  }

  /// `Tor`
  String get ipFlagTor {
    return Intl.message('Tor', name: 'ipFlagTor', desc: '', args: []);
  }

  /// `Abuse history`
  String get ipFlagAbuser {
    return Intl.message(
      'Abuse history',
      name: 'ipFlagAbuser',
      desc: '',
      args: [],
    );
  }

  /// `Organization`
  String get ipOrganization {
    return Intl.message(
      'Organization',
      name: 'ipOrganization',
      desc: '',
      args: [],
    );
  }

  /// `ASN`
  String get ipAsn {
    return Intl.message('ASN', name: 'ipAsn', desc: '', args: []);
  }

  /// `Answered by`
  String get ipQualitySource {
    return Intl.message(
      'Answered by',
      name: 'ipQualitySource',
      desc: '',
      args: [],
    );
  }

  /// `Sources`
  String get ipQualitySources {
    return Intl.message(
      'Sources',
      name: 'ipQualitySources',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't determine the IP type`
  String get ipQualityFailed {
    return Intl.message(
      'Couldn\'t determine the IP type',
      name: 'ipQualityFailed',
      desc: '',
      args: [],
    );
  }

  /// `Check again`
  String get ipQualityRetry {
    return Intl.message(
      'Check again',
      name: 'ipQualityRetry',
      desc: '',
      args: [],
    );
  }

  /// `No type`
  String get ipSourceNoType {
    return Intl.message('No type', name: 'ipSourceNoType', desc: '', args: []);
  }

  /// `Rate limited`
  String get ipSourceRateLimited {
    return Intl.message(
      'Rate limited',
      name: 'ipSourceRateLimited',
      desc: '',
      args: [],
    );
  }

  /// `Different outbound IP`
  String get ipSourceIpMismatch {
    return Intl.message(
      'Different outbound IP',
      name: 'ipSourceIpMismatch',
      desc: '',
      args: [],
    );
  }

  /// `Hide IP`
  String get hideIp {
    return Intl.message('Hide IP', name: 'hideIp', desc: '', args: []);
  }

  /// `Editor unavailable`
  String get editorUnavailable {
    return Intl.message(
      'Editor unavailable',
      name: 'editorUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Replace`
  String get replace {
    return Intl.message('Replace', name: 'replace', desc: '', args: []);
  }

  /// `Replace all`
  String get replaceAll {
    return Intl.message('Replace all', name: 'replaceAll', desc: '', args: []);
  }

  /// `Camera permission required`
  String get cameraPermissionRequired {
    return Intl.message(
      'Camera permission required',
      name: 'cameraPermissionRequired',
      desc: '',
      args: [],
    );
  }

  /// `Allow camera access in system settings to scan QR codes, or choose a QR code image from the album.`
  String get cameraPermissionDesc {
    return Intl.message(
      'Allow camera access in system settings to scan QR codes, or choose a QR code image from the album.',
      name: 'cameraPermissionDesc',
      desc: '',
      args: [],
    );
  }

  /// `Camera unavailable`
  String get cameraUnavailable {
    return Intl.message(
      'Camera unavailable',
      name: 'cameraUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get retry {
    return Intl.message('Retry', name: 'retry', desc: '', args: []);
  }

  /// `This QR code doesn't contain a profile link. Please scan a QR code that contains a subscription or profile link, or import by link instead.`
  String get invalidProfileQrcode {
    return Intl.message(
      'This QR code doesn\'t contain a profile link. Please scan a QR code that contains a subscription or profile link, or import by link instead.',
      name: 'invalidProfileQrcode',
      desc: '',
      args: [],
    );
  }

  /// `DNS queries`
  String get dnsQueries {
    return Intl.message('DNS queries', name: 'dnsQueries', desc: '', args: []);
  }

  /// `Answers`
  String get answers {
    return Intl.message('Answers', name: 'answers', desc: '', args: []);
  }

  /// `Error`
  String get error {
    return Intl.message('Error', name: 'error', desc: '', args: []);
  }

  /// `Initiator`
  String get initiator {
    return Intl.message('Initiator', name: 'initiator', desc: '', args: []);
  }

  /// `Cache`
  String get cache {
    return Intl.message('Cache', name: 'cache', desc: '', args: []);
  }

  /// `No proxy could be read from the links. Please make sure the links are complete and not expired, then try again.`
  String get shareLinksInvalid {
    return Intl.message(
      'No proxy could be read from the links. Please make sure the links are complete and not expired, then try again.',
      name: 'shareLinksInvalid',
      desc: '',
      args: [],
    );
  }

  /// `No proxy could be read from {link}`
  String shareLinkUnreadable(Object link) {
    return Intl.message(
      'No proxy could be read from $link',
      name: 'shareLinkUnreadable',
      desc: '',
      args: [link],
    );
  }

  /// `{name} and others ({count} proxies)`
  String proxiesProfileLabel(Object name, Object count) {
    return Intl.message(
      '$name and others ($count proxies)',
      name: 'proxiesProfileLabel',
      desc: '',
      args: [name, count],
    );
  }

  /// `Username`
  String get username {
    return Intl.message('Username', name: 'username', desc: '', args: []);
  }

  /// `Empty fallback`
  String get emptyFallback {
    return Intl.message(
      'Empty fallback',
      name: 'emptyFallback',
      desc: '',
      args: [],
    );
  }

  /// `Default selection`
  String get defaultSelected {
    return Intl.message(
      'Default selection',
      name: 'defaultSelected',
      desc: '',
      args: [],
    );
  }

  /// `Nodes`
  String get nodes {
    return Intl.message('Nodes', name: 'nodes', desc: '', args: []);
  }

  /// `The name is empty`
  String get customIssueEmptyName {
    return Intl.message(
      'The name is empty',
      name: 'customIssueEmptyName',
      desc: '',
      args: [],
    );
  }

  /// `{name} is a built-in policy name and cannot be used here`
  String customIssueReservedName(Object name) {
    return Intl.message(
      '$name is a built-in policy name and cannot be used here',
      name: 'customIssueReservedName',
      desc: '',
      args: [name],
    );
  }

  /// `The name {name} is already used by another proxy or proxy group`
  String customIssueDuplicateName(Object name) {
    return Intl.message(
      'The name $name is already used by another proxy or proxy group',
      name: 'customIssueDuplicateName',
      desc: '',
      args: [name],
    );
  }

  /// `The core cannot parse this proxy: {message}`
  String customIssueCoreRejected(Object message) {
    return Intl.message(
      'The core cannot parse this proxy: $message',
      name: 'customIssueCoreRejected',
      desc: '',
      args: [message],
    );
  }

  /// `These proxies or policies do not exist: {names}`
  String customIssueMissingProxies(Object names) {
    return Intl.message(
      'These proxies or policies do not exist: $names',
      name: 'customIssueMissingProxies',
      desc: '',
      args: [names],
    );
  }

  /// `These proxy providers do not exist: {names}`
  String customIssueMissingProviders(Object names) {
    return Intl.message(
      'These proxy providers do not exist: $names',
      name: 'customIssueMissingProviders',
      desc: '',
      args: [names],
    );
  }

  /// `No proxies or proxy providers are selected, so the core rejects this group`
  String get customIssueNoProxySource {
    return Intl.message(
      'No proxies or proxy providers are selected, so the core rejects this group',
      name: 'customIssueNoProxySource',
      desc: '',
      args: [],
    );
  }

  /// `Proxy groups reference each other in a loop: {path}`
  String customIssueGroupLoop(Object path) {
    return Intl.message(
      'Proxy groups reference each other in a loop: $path',
      name: 'customIssueGroupLoop',
      desc: '',
      args: [path],
    );
  }

  /// `The empty fallback must be a proxy, but {name} does not exist or is a proxy group`
  String customIssueInvalidEmptyFallback(Object name) {
    return Intl.message(
      'The empty fallback must be a proxy, but $name does not exist or is a proxy group',
      name: 'customIssueInvalidEmptyFallback',
      desc: '',
      args: [name],
    );
  }

  /// `{name} is not a valid regex: {message}`
  String customIssueInvalidFilter(Object name, Object message) {
    return Intl.message(
      '$name is not a valid regex: $message',
      name: 'customIssueInvalidFilter',
      desc: '',
      args: [name, message],
    );
  }

  /// `The dialer proxy {name} does not exist`
  String customIssueMissingDialer(Object name) {
    return Intl.message(
      'The dialer proxy $name does not exist',
      name: 'customIssueMissingDialer',
      desc: '',
      args: [name],
    );
  }

  /// `{proxy} dials through {target}, which leads back to {proxy}, so the dial loops`
  String customIssueDialerLoop(Object proxy, Object target) {
    return Intl.message(
      '$proxy dials through $target, which leads back to $proxy, so the dial loops',
      name: 'customIssueDialerLoop',
      desc: '',
      args: [proxy, target],
    );
  }

  /// `Dialing through {name} leads back to the proxy that uses it, so the connection was stopped`
  String dialerProxyLoopStopped(Object name) {
    return Intl.message(
      'Dialing through $name leads back to the proxy that uses it, so the connection was stopped',
      name: 'dialerProxyLoopStopped',
      desc: '',
      args: [name],
    );
  }

  /// `Size`
  String get fontSize {
    return Intl.message('Size', name: 'fontSize', desc: '', args: []);
  }

  /// `Large`
  String get large {
    return Intl.message('Large', name: 'large', desc: '', args: []);
  }

  /// `Extra large`
  String get extraLarge {
    return Intl.message('Extra large', name: 'extraLarge', desc: '', args: []);
  }

  /// `Filters`
  String get filters {
    return Intl.message('Filters', name: 'filters', desc: '', args: []);
  }

  /// `Label`
  String get label {
    return Intl.message('Label', name: 'label', desc: '', args: []);
  }

  /// `Regex`
  String get regex {
    return Intl.message('Regex', name: 'regex', desc: '', args: []);
  }

  /// `Match case`
  String get matchCase {
    return Intl.message('Match case', name: 'matchCase', desc: '', args: []);
  }

  /// `Not a valid icon set`
  String get invalidIconSet {
    return Intl.message(
      'Not a valid icon set',
      name: 'invalidIconSet',
      desc: '',
      args: [],
    );
  }

  /// `Outbound`
  String get outbound {
    return Intl.message('Outbound', name: 'outbound', desc: '', args: []);
  }

  /// `Strict route`
  String get strictRoute {
    return Intl.message(
      'Strict route',
      name: 'strictRoute',
      desc: '',
      args: [],
    );
  }

  /// `TCP congestion control`
  String get congestionController {
    return Intl.message(
      'TCP congestion control',
      name: 'congestionController',
      desc: '',
      args: [],
    );
  }

  /// `TCP congestion control works only with the mips stack.`
  String get congestionControllerDesc {
    return Intl.message(
      'TCP congestion control works only with the mips stack.',
      name: 'congestionControllerDesc',
      desc: '',
      args: [],
    );
  }

  /// `Route exclude addresses`
  String get routeExcludeAddress {
    return Intl.message(
      'Route exclude addresses',
      name: 'routeExcludeAddress',
      desc: '',
      args: [],
    );
  }

  /// `TCP keep-alive idle`
  String get keepAliveIdle {
    return Intl.message(
      'TCP keep-alive idle',
      name: 'keepAliveIdle',
      desc: '',
      args: [],
    );
  }

  /// `Disable TCP keep-alive`
  String get disableKeepAlive {
    return Intl.message(
      'Disable TCP keep-alive',
      name: 'disableKeepAlive',
      desc: '',
      args: [],
    );
  }

  /// `Strict route keeps traffic such as DNS from bypassing TUN, and with IPv6 off it blocks this device's IPv6 connections.`
  String get strictRouteDesc {
    return Intl.message(
      'Strict route keeps traffic such as DNS from bypassing TUN, and with IPv6 off it blocks this device\'s IPv6 connections.',
      name: 'strictRouteDesc',
      desc: '',
      args: [],
    );
  }

  /// `Startup failed`
  String get initFailed {
    return Intl.message(
      'Startup failed',
      name: 'initFailed',
      desc: '',
      args: [],
    );
  }

  /// `Vessel ran into an error while starting and can't continue. Copy the details to report the problem. If it keeps happening, clearing the data usually lets the app start again.`
  String get initFailedTip {
    return Intl.message(
      'Vessel ran into an error while starting and can\'t continue. Copy the details to report the problem. If it keeps happening, clearing the data usually lets the app start again.',
      name: 'initFailedTip',
      desc: '',
      args: [],
    );
  }

  /// `Error details`
  String get errorDetails {
    return Intl.message(
      'Error details',
      name: 'errorDetails',
      desc: '',
      args: [],
    );
  }

  /// `Stack trace`
  String get stackTrace {
    return Intl.message('Stack trace', name: 'stackTrace', desc: '', args: []);
  }

  /// `This deletes all profiles, settings, and local data, then closes the app. Open it again to start fresh.`
  String get clearDataAndExitTip {
    return Intl.message(
      'This deletes all profiles, settings, and local data, then closes the app. Open it again to start fresh.',
      name: 'clearDataAndExitTip',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't clear the data: {detail}`
  String clearDataFailed(Object detail) {
    return Intl.message(
      'Couldn\'t clear the data: $detail',
      name: 'clearDataFailed',
      desc: '',
      args: [detail],
    );
  }

  /// `Bypass private addresses`
  String get bypassPrivateRoute {
    return Intl.message(
      'Bypass private addresses',
      name: 'bypassPrivateRoute',
      desc: '',
      args: [],
    );
  }

  /// `With Bypass private addresses on, LAN, loopback and multicast addresses skip TUN.`
  String get bypassPrivateRouteDesc {
    return Intl.message(
      'With Bypass private addresses on, LAN, loopback and multicast addresses skip TUN.',
      name: 'bypassPrivateRouteDesc',
      desc: '',
      args: [],
    );
  }

  /// `Disable ICMP forwarding`
  String get disableIcmpForwarding {
    return Intl.message(
      'Disable ICMP forwarding',
      name: 'disableIcmpForwarding',
      desc: '',
      args: [],
    );
  }

  /// `With ICMP forwarding disabled, TUN answers ping itself, so ping no longer shows the real latency.`
  String get disableIcmpForwardingDesc {
    return Intl.message(
      'With ICMP forwarding disabled, TUN answers ping itself, so ping no longer shows the real latency.',
      name: 'disableIcmpForwardingDesc',
      desc: '',
      args: [],
    );
  }

  /// `Excluded interfaces`
  String get excludeInterface {
    return Intl.message(
      'Excluded interfaces',
      name: 'excludeInterface',
      desc: '',
      args: [],
    );
  }

  /// `Traffic arriving on excluded interfaces, such as docker0, skips TUN.`
  String get excludeInterfaceDesc {
    return Intl.message(
      'Traffic arriving on excluded interfaces, such as docker0, skips TUN.',
      name: 'excludeInterfaceDesc',
      desc: '',
      args: [],
    );
  }

  /// `Included interfaces`
  String get includeInterface {
    return Intl.message(
      'Included interfaces',
      name: 'includeInterface',
      desc: '',
      args: [],
    );
  }

  /// `Only traffic arriving on included interfaces goes through TUN, and excluded interfaces no longer apply.`
  String get includeInterfaceDesc {
    return Intl.message(
      'Only traffic arriving on included interfaces goes through TUN, and excluded interfaces no longer apply.',
      name: 'includeInterfaceDesc',
      desc: '',
      args: [],
    );
  }

  /// `Included user IDs`
  String get includeUid {
    return Intl.message(
      'Included user IDs',
      name: 'includeUid',
      desc: '',
      args: [],
    );
  }

  /// `Only traffic from processes of included user IDs goes through TUN.`
  String get includeUidDesc {
    return Intl.message(
      'Only traffic from processes of included user IDs goes through TUN.',
      name: 'includeUidDesc',
      desc: '',
      args: [],
    );
  }

  /// `Excluded user IDs`
  String get excludeUid {
    return Intl.message(
      'Excluded user IDs',
      name: 'excludeUid',
      desc: '',
      args: [],
    );
  }

  /// `Traffic from processes of excluded user IDs skips TUN.`
  String get excludeUidDesc {
    return Intl.message(
      'Traffic from processes of excluded user IDs skips TUN.',
      name: 'excludeUidDesc',
      desc: '',
      args: [],
    );
  }

  /// `Excluded source ports`
  String get excludeSrcPort {
    return Intl.message(
      'Excluded source ports',
      name: 'excludeSrcPort',
      desc: '',
      args: [],
    );
  }

  /// `Traffic from excluded source ports skips TUN.`
  String get excludeSrcPortDesc {
    return Intl.message(
      'Traffic from excluded source ports skips TUN.',
      name: 'excludeSrcPortDesc',
      desc: '',
      args: [],
    );
  }

  /// `Excluded destination ports`
  String get excludeDstPort {
    return Intl.message(
      'Excluded destination ports',
      name: 'excludeDstPort',
      desc: '',
      args: [],
    );
  }

  /// `Traffic to excluded destination ports skips TUN.`
  String get excludeDstPortDesc {
    return Intl.message(
      'Traffic to excluded destination ports skips TUN.',
      name: 'excludeDstPortDesc',
      desc: '',
      args: [],
    );
  }

  /// `UDP timeout`
  String get udpTimeout {
    return Intl.message('UDP timeout', name: 'udpTimeout', desc: '', args: []);
  }

  /// `The UDP timeout is in seconds and works only with the gvisor, system and mixed stacks.`
  String get udpTimeoutDesc {
    return Intl.message(
      'The UDP timeout is in seconds and works only with the gvisor, system and mixed stacks.',
      name: 'udpTimeoutDesc',
      desc: '',
      args: [],
    );
  }

  /// `Without this entry, TUN hijacks every DNS query to port 53 (any:53).`
  String get dnsHijackDesc {
    return Intl.message(
      'Without this entry, TUN hijacks every DNS query to port 53 (any:53).',
      name: 'dnsHijackDesc',
      desc: '',
      args: [],
    );
  }

  /// `Entries added here replace the TUN settings of every profile; anything not added keeps the profile's own setting. Entries a custom profile adds itself take precedence.`
  String get tunOverrideDesc {
    return Intl.message(
      'Entries added here replace the TUN settings of every profile; anything not added keeps the profile\'s own setting. Entries a custom profile adds itself take precedence.',
      name: 'tunOverrideDesc',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =1{1 item} other{{count} items}}`
  String itemsCount(num count) {
    return Intl.plural(
      count,
      one: '1 item',
      other: '$count items',
      name: 'itemsCount',
      desc: '',
      args: [count],
    );
  }

  /// `Name prefix`
  String get additionalPrefix {
    return Intl.message(
      'Name prefix',
      name: 'additionalPrefix',
      desc: '',
      args: [],
    );
  }

  /// `Name suffix`
  String get additionalSuffix {
    return Intl.message(
      'Name suffix',
      name: 'additionalSuffix',
      desc: '',
      args: [],
    );
  }

  /// `Skip certificate verification`
  String get skipCertVerify {
    return Intl.message(
      'Skip certificate verification',
      name: 'skipCertVerify',
      desc: '',
      args: [],
    );
  }

  /// `IP version`
  String get ipVersion {
    return Intl.message('IP version', name: 'ipVersion', desc: '', args: []);
  }

  /// `{label}: {message}`
  String failedItem(Object label, Object message) {
    return Intl.message(
      '$label: $message',
      name: 'failedItem',
      desc: '',
      args: [label, message],
    );
  }

  /// `{count} items failed`
  String failedCount(Object count) {
    return Intl.message(
      '$count items failed',
      name: 'failedCount',
      desc: '',
      args: [count],
    );
  }

  /// `Cipher`
  String get cipher {
    return Intl.message('Cipher', name: 'cipher', desc: '', args: []);
  }

  /// `Protocol`
  String get protocol {
    return Intl.message('Protocol', name: 'protocol', desc: '', args: []);
  }

  /// `Protocol parameter`
  String get protocolParam {
    return Intl.message(
      'Protocol parameter',
      name: 'protocolParam',
      desc: '',
      args: [],
    );
  }

  /// `Obfuscation`
  String get obfs {
    return Intl.message('Obfuscation', name: 'obfs', desc: '', args: []);
  }

  /// `Obfuscation parameter`
  String get obfsParam {
    return Intl.message(
      'Obfuscation parameter',
      name: 'obfsParam',
      desc: '',
      args: [],
    );
  }

  /// `Obfuscation password`
  String get obfsPassword {
    return Intl.message(
      'Obfuscation password',
      name: 'obfsPassword',
      desc: '',
      args: [],
    );
  }

  /// `Obfuscation mode`
  String get obfsMode {
    return Intl.message(
      'Obfuscation mode',
      name: 'obfsMode',
      desc: '',
      args: [],
    );
  }

  /// `Obfuscation host`
  String get obfsHost {
    return Intl.message(
      'Obfuscation host',
      name: 'obfsHost',
      desc: '',
      args: [],
    );
  }

  /// `Plugin`
  String get plugin {
    return Intl.message('Plugin', name: 'plugin', desc: '', args: []);
  }

  /// `Plugin mode`
  String get pluginMode {
    return Intl.message('Plugin mode', name: 'pluginMode', desc: '', args: []);
  }

  /// `Plugin host`
  String get pluginHost {
    return Intl.message('Plugin host', name: 'pluginHost', desc: '', args: []);
  }

  /// `Private key`
  String get privateKey {
    return Intl.message('Private key', name: 'privateKey', desc: '', args: []);
  }

  /// `Public key`
  String get publicKey {
    return Intl.message('Public key', name: 'publicKey', desc: '', args: []);
  }

  /// `Private key passphrase`
  String get privateKeyPassphrase {
    return Intl.message(
      'Private key passphrase',
      name: 'privateKeyPassphrase',
      desc: '',
      args: [],
    );
  }

  /// `Pre-shared key`
  String get preSharedKey {
    return Intl.message(
      'Pre-shared key',
      name: 'preSharedKey',
      desc: '',
      args: [],
    );
  }

  /// `Transport`
  String get transport {
    return Intl.message('Transport', name: 'transport', desc: '', args: []);
  }

  /// `Hop interval`
  String get hopInterval {
    return Intl.message(
      'Hop interval',
      name: 'hopInterval',
      desc: '',
      args: [],
    );
  }

  /// `UDP relay mode`
  String get udpRelayMode {
    return Intl.message(
      'UDP relay mode',
      name: 'udpRelayMode',
      desc: '',
      args: [],
    );
  }

  /// `Allowed IPs`
  String get allowedIps {
    return Intl.message('Allowed IPs', name: 'allowedIps', desc: '', args: []);
  }

  /// `Remote DNS resolution`
  String get remoteDnsResolve {
    return Intl.message(
      'Remote DNS resolution',
      name: 'remoteDnsResolve',
      desc: '',
      args: [],
    );
  }

  /// `Client fingerprint`
  String get clientFingerprint {
    return Intl.message(
      'Client fingerprint',
      name: 'clientFingerprint',
      desc: '',
      args: [],
    );
  }

  /// `Required`
  String get required {
    return Intl.message('Required', name: 'required', desc: '', args: []);
  }

  /// `Age secret key`
  String get ageSecretKey {
    return Intl.message(
      'Age secret key',
      name: 'ageSecretKey',
      desc: '',
      args: [],
    );
  }

  /// `Encrypted profile`
  String get ageEncryptedProfile {
    return Intl.message(
      'Encrypted profile',
      name: 'ageEncryptedProfile',
      desc: '',
      args: [],
    );
  }

  /// `This profile is encrypted with age and needs an age secret key to decrypt`
  String get ageSecretKeyRequiredTip {
    return Intl.message(
      'This profile is encrypted with age and needs an age secret key to decrypt',
      name: 'ageSecretKeyRequiredTip',
      desc: '',
      args: [],
    );
  }

  /// `Running`
  String get running {
    return Intl.message('Running', name: 'running', desc: '', args: []);
  }

  /// `Not running`
  String get notRunning {
    return Intl.message('Not running', name: 'notRunning', desc: '', args: []);
  }

  /// `Traffic takeover`
  String get networkTakeover {
    return Intl.message(
      'Traffic takeover',
      name: 'networkTakeover',
      desc: '',
      args: [],
    );
  }

  /// `Target`
  String get target {
    return Intl.message('Target', name: 'target', desc: '', args: []);
  }

  /// `Duration`
  String get duration {
    return Intl.message('Duration', name: 'duration', desc: '', args: []);
  }

  /// `Traffic`
  String get traffic {
    return Intl.message('Traffic', name: 'traffic', desc: '', args: []);
  }

  /// `Result`
  String get result {
    return Intl.message('Result', name: 'result', desc: '', args: []);
  }

  /// `Took`
  String get elapsed {
    return Intl.message('Took', name: 'elapsed', desc: '', args: []);
  }

  /// `Connection stats`
  String get connectionStats {
    return Intl.message(
      'Connection stats',
      name: 'connectionStats',
      desc: '',
      args: [],
    );
  }

  /// `Done`
  String get done {
    return Intl.message('Done', name: 'done', desc: '', args: []);
  }

  /// `sing-box binary not found`
  String get singBoxBinaryMissing {
    return Intl.message(
      'sing-box binary not found',
      name: 'singBoxBinaryMissing',
      desc: '',
      args: [],
    );
  }

  /// `Unavailable under sing-box`
  String get unavailableUnderSingBox {
    return Intl.message(
      'Unavailable under sing-box',
      name: 'unavailableUnderSingBox',
      desc: '',
      args: [],
    );
  }

  /// `Panel unavailable under sing-box`
  String get singBoxPanelUnavailable {
    return Intl.message(
      'Panel unavailable under sing-box',
      name: 'singBoxPanelUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Failed to switch mode; the previous mode is still in effect. Please make sure the core is running, then try again.`
  String get changeModeFailedTip {
    return Intl.message(
      'Failed to switch mode; the previous mode is still in effect. Please make sure the core is running, then try again.',
      name: 'changeModeFailedTip',
      desc: '',
      args: [],
    );
  }

  /// `Vessel does not bundle sing-box. Download the pinned official build (about 33 MB) into the app data folder — it survives app updates. Placing sing-box.exe manually also works, see tools/singbox/README.md.`
  String get singBoxDownloadHint {
    return Intl.message(
      'Vessel does not bundle sing-box. Download the pinned official build (about 33 MB) into the app data folder — it survives app updates. Placing sing-box.exe manually also works, see tools/singbox/README.md.',
      name: 'singBoxDownloadHint',
      desc: '',
      args: [],
    );
  }

  /// `Download sing-box`
  String get singBoxDownload {
    return Intl.message(
      'Download sing-box',
      name: 'singBoxDownload',
      desc: '',
      args: [],
    );
  }

  /// `Retry download`
  String get singBoxDownloadRetry {
    return Intl.message(
      'Retry download',
      name: 'singBoxDownloadRetry',
      desc: '',
      args: [],
    );
  }

  /// `Downloading sing-box… {percent}%`
  String singBoxDownloading(Object percent) {
    return Intl.message(
      'Downloading sing-box… $percent%',
      name: 'singBoxDownloading',
      desc: '',
      args: [percent],
    );
  }

  /// `App-managed binary (version {version}): {path}`
  String singBoxManagedBinary(Object version, Object path) {
    return Intl.message(
      'App-managed binary (version $version): $path',
      name: 'singBoxManagedBinary',
      desc: '',
      args: [version, path],
    );
  }

  /// `Core switching`
  String get coreSwitchTitle {
    return Intl.message(
      'Core switching',
      name: 'coreSwitchTitle',
      desc: '',
      args: [],
    );
  }

  /// `Stopping the current core…`
  String get coreSwitchStopping {
    return Intl.message(
      'Stopping the current core…',
      name: 'coreSwitchStopping',
      desc: '',
      args: [],
    );
  }

  /// `Starting {core}…`
  String coreSwitchStarting(Object core) {
    return Intl.message(
      'Starting $core…',
      name: 'coreSwitchStarting',
      desc: '',
      args: [core],
    );
  }

  /// `Applying the current profile…`
  String get coreSwitchApplying {
    return Intl.message(
      'Applying the current profile…',
      name: 'coreSwitchApplying',
      desc: '',
      args: [],
    );
  }

  /// `Switch failed. Restoring the previous core…`
  String get coreSwitchRestoring {
    return Intl.message(
      'Switch failed. Restoring the previous core…',
      name: 'coreSwitchRestoring',
      desc: '',
      args: [],
    );
  }

  /// `No profile is selected. Pick a profile on the Profiles page first, then switch the core.`
  String get coreSwitchNoProfile {
    return Intl.message(
      'No profile is selected. Pick a profile on the Profiles page first, then switch the core.',
      name: 'coreSwitchNoProfile',
      desc: '',
      args: [],
    );
  }

  /// `The current profile is empty or cannot be read. Check the profile, then try again.`
  String get coreSwitchProfileUnreadable {
    return Intl.message(
      'The current profile is empty or cannot be read. Check the profile, then try again.',
      name: 'coreSwitchProfileUnreadable',
      desc: '',
      args: [],
    );
  }

  /// `The current profile cannot be converted for {core}, so the switch was cancelled. Adjust the profile, then try again.`
  String coreSwitchNotRenderable(Object core) {
    return Intl.message(
      'The current profile cannot be converted for $core, so the switch was cancelled. Adjust the profile, then try again.',
      name: 'coreSwitchNotRenderable',
      desc: '',
      args: [core],
    );
  }

  /// `The sing-box service did not answer the configuration check, so the switch was cancelled. This does not mean the profile is invalid; wait a moment, then try again.`
  String get coreSwitchCheckUnresponsive {
    return Intl.message(
      'The sing-box service did not answer the configuration check, so the switch was cancelled. This does not mean the profile is invalid; wait a moment, then try again.',
      name: 'coreSwitchCheckUnresponsive',
      desc: '',
      args: [],
    );
  }

  /// `The current core could not be stopped, so the switch was cancelled. Try again in a moment, or stop the core on the dashboard first.`
  String get coreSwitchStopFailed {
    return Intl.message(
      'The current core could not be stopped, so the switch was cancelled. Try again in a moment, or stop the core on the dashboard first.',
      name: 'coreSwitchStopFailed',
      desc: '',
      args: [],
    );
  }

  /// `{core} failed to start. Check the logs, then try again.`
  String coreSwitchStartFailed(Object core) {
    return Intl.message(
      '$core failed to start. Check the logs, then try again.',
      name: 'coreSwitchStartFailed',
      desc: '',
      args: [core],
    );
  }

  /// `{core} failed to start, so {restored} is running again. Try again in a moment.`
  String coreSwitchStartFailedRestored(Object core, Object restored) {
    return Intl.message(
      '$core failed to start, so $restored is running again. Try again in a moment.',
      name: 'coreSwitchStartFailedRestored',
      desc: '',
      args: [core, restored],
    );
  }

  /// `The core started, but the current profile could not be applied. Try again in a moment.`
  String get coreSwitchApplyFailed {
    return Intl.message(
      'The core started, but the current profile could not be applied. Try again in a moment.',
      name: 'coreSwitchApplyFailed',
      desc: '',
      args: [],
    );
  }

  /// `The profile could not be applied, so {restored} is running again. Try again in a moment.`
  String coreSwitchApplyFailedRestored(Object restored) {
    return Intl.message(
      'The profile could not be applied, so $restored is running again. Try again in a moment.',
      name: 'coreSwitchApplyFailedRestored',
      desc: '',
      args: [restored],
    );
  }

  /// `The sing-box binary could not be downloaded, so the switch was cancelled. Check the network and retry, or place sing-box.exe manually as described.`
  String get coreSwitchBinaryUnavailable {
    return Intl.message(
      'The sing-box binary could not be downloaded, so the switch was cancelled. Check the network and retry, or place sing-box.exe manually as described.',
      name: 'coreSwitchBinaryUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `TUN is enabled, which needs administrator rights. Run the app as administrator, then switch again.`
  String get coreSwitchAdminRequired {
    return Intl.message(
      'TUN is enabled, which needs administrator rights. Run the app as administrator, then switch again.',
      name: 'coreSwitchAdminRequired',
      desc: '',
      args: [],
    );
  }

  /// `The sing-box service channel is unavailable, so the switch was cancelled. Restart the app, then try again.`
  String get coreSwitchChannelUnavailable {
    return Intl.message(
      'The sing-box service channel is unavailable, so the switch was cancelled. Restart the app, then try again.',
      name: 'coreSwitchChannelUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `This platform does not support switching to sing-box. Please keep using the mihomo core.`
  String get coreSwitchPlatformUnsupported {
    return Intl.message(
      'This platform does not support switching to sing-box. Please keep using the mihomo core.',
      name: 'coreSwitchPlatformUnsupported',
      desc: '',
      args: [],
    );
  }

  /// `The switch failed, and the previous core could not be restarted either. Start a core manually on the dashboard.`
  String get coreSwitchRollbackFailed {
    return Intl.message(
      'The switch failed, and the previous core could not be restarted either. Start a core manually on the dashboard.',
      name: 'coreSwitchRollbackFailed',
      desc: '',
      args: [],
    );
  }

  /// `The switch failed. The previous core is unchanged; try again in a moment.`
  String get coreSwitchFailed {
    return Intl.message(
      'The switch failed. The previous core is unchanged; try again in a moment.',
      name: 'coreSwitchFailed',
      desc: '',
      args: [],
    );
  }

  /// `Original message: {detail}`
  String coreSwitchFailureDetail(Object detail) {
    return Intl.message(
      'Original message: $detail',
      name: 'coreSwitchFailureDetail',
      desc: '',
      args: [detail],
    );
  }

  /// `sing-box is running (Android TUN)`
  String get singBoxStatusRunningTun {
    return Intl.message(
      'sing-box is running (Android TUN)',
      name: 'singBoxStatusRunningTun',
      desc: '',
      args: [],
    );
  }

  /// `sing-box is running, system proxy 127.0.0.1:{port}`
  String singBoxStatusRunningSystemProxy(Object port) {
    return Intl.message(
      'sing-box is running, system proxy 127.0.0.1:$port',
      name: 'singBoxStatusRunningSystemProxy',
      desc: '',
      args: [port],
    );
  }

  /// `sing-box is running (Android TUN, native config passed through, panel 127.0.0.1:{port})`
  String singBoxStatusRunningNativeTun(Object port) {
    return Intl.message(
      'sing-box is running (Android TUN, native config passed through, panel 127.0.0.1:$port)',
      name: 'singBoxStatusRunningNativeTun',
      desc: '',
      args: [port],
    );
  }

  /// `sing-box is running, system proxy 127.0.0.1:{port} (native config passed through)`
  String singBoxStatusRunningNativeProxy(Object port) {
    return Intl.message(
      'sing-box is running, system proxy 127.0.0.1:$port (native config passed through)',
      name: 'singBoxStatusRunningNativeProxy',
      desc: '',
      args: [port],
    );
  }

  /// `sing-box is running (Android TUN, panel 127.0.0.1:{port})`
  String singBoxStatusRunningRenderedTun(Object port) {
    return Intl.message(
      'sing-box is running (Android TUN, panel 127.0.0.1:$port)',
      name: 'singBoxStatusRunningRenderedTun',
      desc: '',
      args: [port],
    );
  }

  /// `sing-box is running, system proxy 127.0.0.1:{port}`
  String singBoxStatusRunningRenderedProxy(Object port) {
    return Intl.message(
      'sing-box is running, system proxy 127.0.0.1:$port',
      name: 'singBoxStatusRunningRenderedProxy',
      desc: '',
      args: [port],
    );
  }

  /// ` ({count} rules or nodes were not translated; see the export notes)`
  String singBoxStatusUntranslatedSuffix(Object count) {
    return Intl.message(
      ' ($count rules or nodes were not translated; see the export notes)',
      name: 'singBoxStatusUntranslatedSuffix',
      desc: '',
      args: [count],
    );
  }

  /// `sing-box exited unexpectedly (exit code {code})`
  String singBoxStatusCrashed(Object code) {
    return Intl.message(
      'sing-box exited unexpectedly (exit code $code)',
      name: 'singBoxStatusCrashed',
      desc: '',
      args: [code],
    );
  }

  /// `Please reconnect. If it keeps happening, check the logs or switch to the mihomo core.`
  String get singBoxStatusCrashNextStep {
    return Intl.message(
      'Please reconnect. If it keeps happening, check the logs or switch to the mihomo core.',
      name: 'singBoxStatusCrashNextStep',
      desc: '',
      args: [],
    );
  }

  /// `no log output`
  String get singBoxStatusCrashNoLog {
    return Intl.message(
      'no log output',
      name: 'singBoxStatusCrashNoLog',
      desc: '',
      args: [],
    );
  }

  /// `The config is empty or not a recognizable Clash config`
  String get singBoxDetailEmptyOrUnknownClash {
    return Intl.message(
      'The config is empty or not a recognizable Clash config',
      name: 'singBoxDetailEmptyOrUnknownClash',
      desc: '',
      args: [],
    );
  }

  /// `This config is a native sing-box config that mihomo cannot use; switch to the sing-box core`
  String get singBoxDetailNativeForMihomo {
    return Intl.message(
      'This config is a native sing-box config that mihomo cannot use; switch to the sing-box core',
      name: 'singBoxDetailNativeForMihomo',
      desc: '',
      args: [],
    );
  }

  /// `The native config does not declare clash_api (experimental.clash_api), so Vessel cannot take over its panel`
  String get singBoxDetailNativeNoClashApi {
    return Intl.message(
      'The native config does not declare clash_api (experimental.clash_api), so Vessel cannot take over its panel',
      name: 'singBoxDetailNativeNoClashApi',
      desc: '',
      args: [],
    );
  }

  /// `No outbound is usable by sing-box; the config only has direct/block outbounds`
  String get singBoxDetailNoUsableOutbound {
    return Intl.message(
      'No outbound is usable by sing-box; the config only has direct/block outbounds',
      name: 'singBoxDetailNoUsableOutbound',
      desc: '',
      args: [],
    );
  }

  /// `No usable outbound`
  String get singBoxDetailNoUsableOutboundSummary {
    return Intl.message(
      'No usable outbound',
      name: 'singBoxDetailNoUsableOutboundSummary',
      desc: '',
      args: [],
    );
  }

  /// `sing-box started, but its panel API did not respond`
  String get singBoxDetailPanelUnresponsive {
    return Intl.message(
      'sing-box started, but its panel API did not respond',
      name: 'singBoxDetailPanelUnresponsive',
      desc: '',
      args: [],
    );
  }

  /// `mihomo could not be stopped, so sing-box was not started, to avoid both cores running at once.`
  String get singBoxDetailMihomoStopFailed {
    return Intl.message(
      'mihomo could not be stopped, so sing-box was not started, to avoid both cores running at once.',
      name: 'singBoxDetailMihomoStopFailed',
      desc: '',
      args: [],
    );
  }

  /// `mihomo answered the stop, but its running state or ports are not released yet, so sing-box was not started.`
  String get singBoxDetailMihomoStopUnreleased {
    return Intl.message(
      'mihomo answered the stop, but its running state or ports are not released yet, so sing-box was not started.',
      name: 'singBoxDetailMihomoStopUnreleased',
      desc: '',
      args: [],
    );
  }

  /// `sing-box did not confirm the stop and is still running. Tap disconnect again to retry.`
  String get singBoxStopUnconfirmed {
    return Intl.message(
      'sing-box did not confirm the stop and is still running. Tap disconnect again to retry.',
      name: 'singBoxStopUnconfirmed',
      desc: '',
      args: [],
    );
  }

  /// `Node protocols not supported by sing-box: {entries}`
  String singBoxDropProtocols(Object entries) {
    return Intl.message(
      'Node protocols not supported by sing-box: $entries',
      name: 'singBoxDropProtocols',
      desc: '',
      args: [entries],
    );
  }

  /// `Unusable nodes ×{count}`
  String singBoxDropNodesUnusable(Object count) {
    return Intl.message(
      'Unusable nodes ×$count',
      name: 'singBoxDropNodesUnusable',
      desc: '',
      args: [count],
    );
  }

  /// `Groups with no usable member ×{count}`
  String singBoxDropGroupsDead(Object count) {
    return Intl.message(
      'Groups with no usable member ×$count',
      name: 'singBoxDropGroupsDead',
      desc: '',
      args: [count],
    );
  }

  /// `Unsupported group types ×{count}`
  String singBoxDropGroupTypes(Object count) {
    return Intl.message(
      'Unsupported group types ×$count',
      name: 'singBoxDropGroupTypes',
      desc: '',
      args: [count],
    );
  }

  /// `REJECT members skipped ×{count}`
  String singBoxDropRejectMembers(Object count) {
    return Intl.message(
      'REJECT members skipped ×$count',
      name: 'singBoxDropRejectMembers',
      desc: '',
      args: [count],
    );
  }

  /// `Rules not translated ×{count}`
  String singBoxDropRules(Object count) {
    return Intl.message(
      'Rules not translated ×$count',
      name: 'singBoxDropRules',
      desc: '',
      args: [count],
    );
  }

  /// `Other untranslated items ×{count}`
  String singBoxDropOthers(Object count) {
    return Intl.message(
      'Other untranslated items ×$count',
      name: 'singBoxDropOthers',
      desc: '',
      args: [count],
    );
  }

  /// `sing-box is already running.`
  String get singBoxDetailStartAlreadyRunning {
    return Intl.message(
      'sing-box is already running.',
      name: 'singBoxDetailStartAlreadyRunning',
      desc: '',
      args: [],
    );
  }

  /// `sing-box exited shortly after starting (exit code {code}).`
  String singBoxDetailStartExitedEarly(Object code) {
    return Intl.message(
      'sing-box exited shortly after starting (exit code $code).',
      name: 'singBoxDetailStartExitedEarly',
      desc: '',
      args: [code],
    );
  }

  /// `sing-box is starting slowly and is still not ready after {seconds} seconds. Please wait a little longer; if it stays unresponsive, check the logs.`
  String singBoxDetailStartSlow(Object seconds) {
    return Intl.message(
      'sing-box is starting slowly and is still not ready after $seconds seconds. Please wait a little longer; if it stays unresponsive, check the logs.',
      name: 'singBoxDetailStartSlow',
      desc: '',
      args: [seconds],
    );
  }

  /// `The sing-box process is still running, but its panel channel did not answer within {seconds} seconds, so this start was stopped. Please retry; if it keeps happening, check the logs or switch to the mihomo core.`
  String singBoxDetailStartChannelTimeout(Object seconds) {
    return Intl.message(
      'The sing-box process is still running, but its panel channel did not answer within $seconds seconds, so this start was stopped. Please retry; if it keeps happening, check the logs or switch to the mihomo core.',
      name: 'singBoxDetailStartChannelTimeout',
      desc: '',
      args: [seconds],
    );
  }

  /// `The previous core has not released port {port}; the switch was aborted.`
  String singBoxDetailSwitchPortNotReleased(Object port) {
    return Intl.message(
      'The previous core has not released port $port; the switch was aborted.',
      name: 'singBoxDetailSwitchPortNotReleased',
      desc: '',
      args: [port],
    );
  }

  /// `Direct`
  String get singBoxDownloadRouteDirect {
    return Intl.message(
      'Direct',
      name: 'singBoxDownloadRouteDirect',
      desc: '',
      args: [],
    );
  }

  /// `System proxy`
  String get singBoxDownloadRouteSystemProxy {
    return Intl.message(
      'System proxy',
      name: 'singBoxDownloadRouteSystemProxy',
      desc: '',
      args: [],
    );
  }

  /// `Core proxy`
  String get singBoxDownloadRouteAppProxy {
    return Intl.message(
      'Core proxy',
      name: 'singBoxDownloadRouteAppProxy',
      desc: '',
      args: [],
    );
  }

  /// `Downloading sing-box failed: tried {routes} in turn, none succeeded. Check the network and retry.`
  String singBoxDownloadFailedAllRoutes(Object routes) {
    return Intl.message(
      'Downloading sing-box failed: tried $routes in turn, none succeeded. Check the network and retry.',
      name: 'singBoxDownloadFailedAllRoutes',
      desc: '',
      args: [routes],
    );
  }

  /// `Downloading sing-box failed: the server returned {statusCode}. Please try again later. If it keeps failing, check the network and download again.`
  String singBoxDownloadFailedHttp(Object statusCode) {
    return Intl.message(
      'Downloading sing-box failed: the server returned $statusCode. Please try again later. If it keeps failing, check the network and download again.',
      name: 'singBoxDownloadFailedHttp',
      desc: '',
      args: [statusCode],
    );
  }

  /// `Unsupported Windows architecture: {arch}. Please use a build that matches this machine, or keep using the mihomo core.`
  String singBoxDownloadUnsupportedArch(Object arch) {
    return Intl.message(
      'Unsupported Windows architecture: $arch. Please use a build that matches this machine, or keep using the mihomo core.',
      name: 'singBoxDownloadUnsupportedArch',
      desc: '',
      args: [arch],
    );
  }

  /// `Downloading sing-box timed out. Check the network and retry.`
  String get singBoxDownloadTimeout {
    return Intl.message(
      'Downloading sing-box timed out. Check the network and retry.',
      name: 'singBoxDownloadTimeout',
      desc: '',
      args: [],
    );
  }

  /// `Downloading sing-box failed. Check the network and retry.`
  String get singBoxDownloadFailedGeneric {
    return Intl.message(
      'Downloading sing-box failed. Check the network and retry.',
      name: 'singBoxDownloadFailedGeneric',
      desc: '',
      args: [],
    );
  }

  /// `The downloaded sing-box archive failed its checksum and was deleted. Please retry.`
  String get singBoxDownloadChecksumMismatch {
    return Intl.message(
      'The downloaded sing-box archive failed its checksum and was deleted. Please retry.',
      name: 'singBoxDownloadChecksumMismatch',
      desc: '',
      args: [],
    );
  }

  /// `The downloaded sing-box archive contains no usable sing-box.exe. Please download again. If it still fails, place sing-box.exe manually as the download notes describe.`
  String get singBoxDownloadNoBinaryInArchive {
    return Intl.message(
      'The downloaded sing-box archive contains no usable sing-box.exe. Please download again. If it still fails, place sing-box.exe manually as the download notes describe.',
      name: 'singBoxDownloadNoBinaryInArchive',
      desc: '',
      args: [],
    );
  }

  /// `The config is not valid JSON and cannot be used as a native sing-box config. Please fix the config and import it again, or switch to the mihomo core.`
  String get singBoxNativeInvalidJson {
    return Intl.message(
      'The config is not valid JSON and cannot be used as a native sing-box config. Please fix the config and import it again, or switch to the mihomo core.',
      name: 'singBoxNativeInvalidJson',
      desc: '',
      args: [],
    );
  }

  /// `The config top level is not a JSON object and cannot be used as a native sing-box config. Please make the top level a JSON object and import again, or switch to the mihomo core.`
  String get singBoxNativeTopNotObject {
    return Intl.message(
      'The config top level is not a JSON object and cannot be used as a native sing-box config. Please make the top level a JSON object and import again, or switch to the mihomo core.',
      name: 'singBoxNativeTopNotObject',
      desc: '',
      args: [],
    );
  }

  /// `The config has no outbounds and cannot be used as a native sing-box config. Please add outbounds and import again, or switch to the mihomo core.`
  String get singBoxNativeMissingOutbounds {
    return Intl.message(
      'The config has no outbounds and cannot be used as a native sing-box config. Please add outbounds and import again, or switch to the mihomo core.',
      name: 'singBoxNativeMissingOutbounds',
      desc: '',
      args: [],
    );
  }

  /// `Port {port} is still held by another program (owner unknown); sing-box was not started`
  String singBoxPortBusyUnknown(Object port) {
    return Intl.message(
      'Port $port is still held by another program (owner unknown); sing-box was not started',
      name: 'singBoxPortBusyUnknown',
      desc: '',
      args: [port],
    );
  }

  /// `Port {port} is still held by a leftover sing-box from the previous run (PID {pid}); sing-box was not started`
  String singBoxPortBusyLeftover(Object port, Object pid) {
    return Intl.message(
      'Port $port is still held by a leftover sing-box from the previous run (PID $pid); sing-box was not started',
      name: 'singBoxPortBusyLeftover',
      desc: '',
      args: [port, pid],
    );
  }

  /// `Port {port} is still held by this app's mihomo core process (PID {pid}); sing-box was not started`
  String singBoxPortBusyOwnMihomo(Object port, Object pid) {
    return Intl.message(
      'Port $port is still held by this app\'s mihomo core process (PID $pid); sing-box was not started',
      name: 'singBoxPortBusyOwnMihomo',
      desc: '',
      args: [port, pid],
    );
  }

  /// `Port {port} is still held by an unknown program (PID {pid}); sing-box was not started`
  String singBoxPortBusyUnknownProgram(Object port, Object pid) {
    return Intl.message(
      'Port $port is still held by an unknown program (PID $pid); sing-box was not started',
      name: 'singBoxPortBusyUnknownProgram',
      desc: '',
      args: [port, pid],
    );
  }

  /// `Port {port} is still held by {name} (PID {pid}); sing-box was not started`
  String singBoxPortBusyNamedProgram(Object port, Object name, Object pid) {
    return Intl.message(
      'Port $port is still held by $name (PID $pid); sing-box was not started',
      name: 'singBoxPortBusyNamedProgram',
      desc: '',
      args: [port, name, pid],
    );
  }

  /// `Unknown sing-box message ({code})`
  String singBoxMsgUnknown(Object code) {
    return Intl.message(
      'Unknown sing-box message ($code)',
      name: 'singBoxMsgUnknown',
      desc: '',
      args: [code],
    );
  }

  /// `Sing-box degradations`
  String get singBoxDegradationsTitle {
    return Intl.message(
      'Sing-box degradations',
      name: 'singBoxDegradationsTitle',
      desc: '',
      args: [],
    );
  }

  /// `{count} sing-box degradations`
  String singBoxDegradationsCount(Object count) {
    return Intl.message(
      '$count sing-box degradations',
      name: 'singBoxDegradationsCount',
      desc: '',
      args: [count],
    );
  }

  /// `Everything is carried over to sing-box`
  String get singBoxDegradationsAllCarried {
    return Intl.message(
      'Everything is carried over to sing-box',
      name: 'singBoxDegradationsAllCarried',
      desc: '',
      args: [],
    );
  }

  /// `Native sing-box config, used as-is: nothing is translated, so no degradation list applies`
  String get singBoxDegradationsNative {
    return Intl.message(
      'Native sing-box config, used as-is: nothing is translated, so no degradation list applies',
      name: 'singBoxDegradationsNative',
      desc: '',
      args: [],
    );
  }

  /// `Imported, with sing-box degradations`
  String get singBoxDegradationsImportTitle {
    return Intl.message(
      'Imported, with sing-box degradations',
      name: 'singBoxDegradationsImportTitle',
      desc: '',
      args: [],
    );
  }

  /// `{count} items in this profile are degraded under sing-box; the list names each one.`
  String singBoxDegradationsImportSummary(Object count) {
    return Intl.message(
      '$count items in this profile are degraded under sing-box; the list names each one.',
      name: 'singBoxDegradationsImportSummary',
      desc: '',
      args: [count],
    );
  }

  /// `View list`
  String get singBoxDegradationsView {
    return Intl.message(
      'View list',
      name: 'singBoxDegradationsView',
      desc: '',
      args: [],
    );
  }

  /// `Node protocols`
  String get singBoxDegradationKindNodeProtocol {
    return Intl.message(
      'Node protocols',
      name: 'singBoxDegradationKindNodeProtocol',
      desc: '',
      args: [],
    );
  }

  /// `Group types`
  String get singBoxDegradationKindGroupType {
    return Intl.message(
      'Group types',
      name: 'singBoxDegradationKindGroupType',
      desc: '',
      args: [],
    );
  }

  /// `Nested groups`
  String get singBoxDegradationKindGroupNested {
    return Intl.message(
      'Nested groups',
      name: 'singBoxDegradationKindGroupNested',
      desc: '',
      args: [],
    );
  }

  /// `Group members`
  String get singBoxDegradationKindGroupMember {
    return Intl.message(
      'Group members',
      name: 'singBoxDegradationKindGroupMember',
      desc: '',
      args: [],
    );
  }

  /// `Dropped groups`
  String get singBoxDegradationKindGroupDropped {
    return Intl.message(
      'Dropped groups',
      name: 'singBoxDegradationKindGroupDropped',
      desc: '',
      args: [],
    );
  }

  /// `Chains`
  String get singBoxDegradationKindChain {
    return Intl.message(
      'Chains',
      name: 'singBoxDegradationKindChain',
      desc: '',
      args: [],
    );
  }

  /// `Routing`
  String get singBoxDegradationKindRouting {
    return Intl.message(
      'Routing',
      name: 'singBoxDegradationKindRouting',
      desc: '',
      args: [],
    );
  }

  /// `Other`
  String get singBoxDegradationKindOther {
    return Intl.message(
      'Other',
      name: 'singBoxDegradationKindOther',
      desc: '',
      args: [],
    );
  }

  /// `Protocol {type} is not supported by sing-box. To make this take effect, please switch to the mihomo core.`
  String singBoxDegradationReasonNodeProtocol(Object type) {
    return Intl.message(
      'Protocol $type is not supported by sing-box. To make this take effect, please switch to the mihomo core.',
      name: 'singBoxDegradationReasonNodeProtocol',
      desc: '',
      args: [type],
    );
  }

  /// `Missing a field sing-box requires (the WireGuard local address). Please add the WireGuard local address and import again.`
  String get singBoxDegradationReasonNodeUnusable {
    return Intl.message(
      'Missing a field sing-box requires (the WireGuard local address). Please add the WireGuard local address and import again.',
      name: 'singBoxDegradationReasonNodeUnusable',
      desc: '',
      args: [],
    );
  }

  /// `Group type {type} is not carried over; only select and url-test are. Please change the group type to select or url-test and import again, or switch to the mihomo core.`
  String singBoxDegradationReasonGroupType(Object type) {
    return Intl.message(
      'Group type $type is not carried over; only select and url-test are. Please change the group type to select or url-test and import again, or switch to the mihomo core.',
      name: 'singBoxDegradationReasonGroupType',
      desc: '',
      args: [type],
    );
  }

  /// `Its members include other groups; nested groups are not carried over. Please expand nested groups into nodes and import again, or switch to the mihomo core.`
  String get singBoxDegradationReasonGroupNested {
    return Intl.message(
      'Its members include other groups; nested groups are not carried over. Please expand nested groups into nodes and import again, or switch to the mihomo core.',
      name: 'singBoxDegradationReasonGroupNested',
      desc: '',
      args: [],
    );
  }

  /// `Member {member} is unavailable under sing-box and was pruned. To make this take effect, please switch to the mihomo core.`
  String singBoxDegradationReasonGroupMember(Object member) {
    return Intl.message(
      'Member $member is unavailable under sing-box and was pruned. To make this take effect, please switch to the mihomo core.',
      name: 'singBoxDegradationReasonGroupMember',
      desc: '',
      args: [member],
    );
  }

  /// `REJECT has no sing-box outbound and was pruned. To make this take effect, please switch to the mihomo core.`
  String get singBoxDegradationReasonGroupMemberReject {
    return Intl.message(
      'REJECT has no sing-box outbound and was pruned. To make this take effect, please switch to the mihomo core.',
      name: 'singBoxDegradationReasonGroupMemberReject',
      desc: '',
      args: [],
    );
  }

  /// `Every member is unavailable, so the group was dropped. Please check that the member nodes work and import again, or switch to the mihomo core.`
  String get singBoxDegradationReasonGroupDropped {
    return Intl.message(
      'Every member is unavailable, so the group was dropped. Please check that the member nodes work and import again, or switch to the mihomo core.',
      name: 'singBoxDegradationReasonGroupDropped',
      desc: '',
      args: [],
    );
  }

  /// `The chain target is unavailable under sing-box, so the chain does not apply. To make this take effect, please switch to the mihomo core.`
  String get singBoxDegradationReasonChain {
    return Intl.message(
      'The chain target is unavailable under sing-box, so the chain does not apply. To make this take effect, please switch to the mihomo core.',
      name: 'singBoxDegradationReasonChain',
      desc: '',
      args: [],
    );
  }

  /// `Group-level dialer-proxy has no sing-box equivalent. To make this take effect, please switch to the mihomo core.`
  String get singBoxDegradationReasonChainGroup {
    return Intl.message(
      'Group-level dialer-proxy has no sing-box equivalent. To make this take effect, please switch to the mihomo core.',
      name: 'singBoxDegradationReasonChainGroup',
      desc: '',
      args: [],
    );
  }

  /// `{count} subscription rules were not carried over; the built-in template applies. To use the subscription rules, please switch to the mihomo core or adjust the routing template.`
  String singBoxDegradationReasonRouting(Object count) {
    return Intl.message(
      '$count subscription rules were not carried over; the built-in template applies. To use the subscription rules, please switch to the mihomo core or adjust the routing template.',
      name: 'singBoxDegradationReasonRouting',
      desc: '',
      args: [count],
    );
  }

  /// `Its members form a reference cycle; the whole group is not carried over. Please fix the member references and import again, or switch to the mihomo core.`
  String get singBoxDegradationReasonGroupCycle {
    return Intl.message(
      'Its members form a reference cycle; the whole group is not carried over. Please fix the member references and import again, or switch to the mihomo core.',
      name: 'singBoxDegradationReasonGroupCycle',
      desc: '',
      args: [],
    );
  }

  /// `Subscription routing rules`
  String get singBoxDegradationRoutingItemName {
    return Intl.message(
      'Subscription routing rules',
      name: 'singBoxDegradationRoutingItemName',
      desc: '',
      args: [],
    );
  }

  /// `Protocol {type} is outside the sing-box render contract`
  String singBoxDegradationSourceProtocol(Object type) {
    return Intl.message(
      'Protocol $type is outside the sing-box render contract',
      name: 'singBoxDegradationSourceProtocol',
      desc: '',
      args: [type],
    );
  }

  /// `WireGuard node is missing its local address (ip/ipv6)`
  String get singBoxDegradationSourceWireguard {
    return Intl.message(
      'WireGuard node is missing its local address (ip/ipv6)',
      name: 'singBoxDegradationSourceWireguard',
      desc: '',
      args: [],
    );
  }

  /// `Group type {type} is not carried over (the contract keeps only select / url-test)`
  String singBoxDegradationSourceGroupType(Object type) {
    return Intl.message(
      'Group type $type is not carried over (the contract keeps only select / url-test)',
      name: 'singBoxDegradationSourceGroupType',
      desc: '',
      args: [type],
    );
  }

  /// `Group members form a reference cycle; the whole group is not carried over`
  String get singBoxDegradationSourceGroupCycle {
    return Intl.message(
      'Group members form a reference cycle; the whole group is not carried over',
      name: 'singBoxDegradationSourceGroupCycle',
      desc: '',
      args: [],
    );
  }

  /// `Group members nest deeper than one level; the whole group is not carried over`
  String get singBoxDegradationSourceGroupNested {
    return Intl.message(
      'Group members nest deeper than one level; the whole group is not carried over',
      name: 'singBoxDegradationSourceGroupNested',
      desc: '',
      args: [],
    );
  }

  /// `REJECT members have no outbound in sing-box 1.13+ and were dropped`
  String get singBoxDegradationSourceReject {
    return Intl.message(
      'REJECT members have no outbound in sing-box 1.13+ and were dropped',
      name: 'singBoxDegradationSourceReject',
      desc: '',
      args: [],
    );
  }

  /// `Member {member} is unusable in sing-box and was dropped`
  String singBoxDegradationSourceMember(Object member) {
    return Intl.message(
      'Member $member is unusable in sing-box and was dropped',
      name: 'singBoxDegradationSourceMember',
      desc: '',
      args: [member],
    );
  }

  /// `All group members are unusable`
  String get singBoxDegradationSourceGroupDropped {
    return Intl.message(
      'All group members are unusable',
      name: 'singBoxDegradationSourceGroupDropped',
      desc: '',
      args: [],
    );
  }

  /// `A total of {count} subscription rules were not carried over; the built-in template applies`
  String singBoxDegradationSourceRouting(Object count) {
    return Intl.message(
      'A total of $count subscription rules were not carried over; the built-in template applies',
      name: 'singBoxDegradationSourceRouting',
      desc: '',
      args: [count],
    );
  }

  /// `The chained dialer target is unusable in sing-box; no detour was written`
  String get singBoxDegradationSourceChain {
    return Intl.message(
      'The chained dialer target is unusable in sing-box; no detour was written',
      name: 'singBoxDegradationSourceChain',
      desc: '',
      args: [],
    );
  }

  /// `Group-level dialer-proxy has no sing-box field`
  String get singBoxDegradationSourceChainGroup {
    return Intl.message(
      'Group-level dialer-proxy has no sing-box field',
      name: 'singBoxDegradationSourceChainGroup',
      desc: '',
      args: [],
    );
  }

  /// `Main`
  String get mainScreen {
    return Intl.message('Main', name: 'mainScreen', desc: '', args: []);
  }

  /// `Subscriptions`
  String get subscriptions {
    return Intl.message(
      'Subscriptions',
      name: 'subscriptions',
      desc: '',
      args: [],
    );
  }

  /// `Current exit`
  String get currentExit {
    return Intl.message(
      'Current exit',
      name: 'currentExit',
      desc: '',
      args: [],
    );
  }

  /// `{core} not running`
  String coreNotRunning(Object core) {
    return Intl.message(
      '$core not running',
      name: 'coreNotRunning',
      desc: '',
      args: [core],
    );
  }

  /// `Advanced`
  String get advanced {
    return Intl.message('Advanced', name: 'advanced', desc: '', args: []);
  }

  /// `Proxy and speed test`
  String get proxySettings {
    return Intl.message(
      'Proxy and speed test',
      name: 'proxySettings',
      desc: '',
      args: [],
    );
  }

  /// `Kernel`
  String get kernel {
    return Intl.message('Kernel', name: 'kernel', desc: '', args: []);
  }

  /// `List display`
  String get listDisplay {
    return Intl.message(
      'List display',
      name: 'listDisplay',
      desc: '',
      args: [],
    );
  }

  /// `Resolution`
  String get nameResolution {
    return Intl.message(
      'Resolution',
      name: 'nameResolution',
      desc: '',
      args: [],
    );
  }

  /// `Universal import`
  String get universalImportTitle {
    return Intl.message(
      'Universal import',
      name: 'universalImportTitle',
      desc: '',
      args: [],
    );
  }

  /// `Clash / sing-box / share links / subscriptions, all in one import`
  String get universalImportSubtitle {
    return Intl.message(
      'Clash / sing-box / share links / subscriptions, all in one import',
      name: 'universalImportSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Import from subscription URL`
  String get universalImportFromUrl {
    return Intl.message(
      'Import from subscription URL',
      name: 'universalImportFromUrl',
      desc: '',
      args: [],
    );
  }

  /// `Supports Clash / sing-box / share links`
  String get universalImportFromUrlDesc {
    return Intl.message(
      'Supports Clash / sing-box / share links',
      name: 'universalImportFromUrlDesc',
      desc: '',
      args: [],
    );
  }

  /// `Download and parse`
  String get universalImportDownloadParse {
    return Intl.message(
      'Download and parse',
      name: 'universalImportDownloadParse',
      desc: '',
      args: [],
    );
  }

  /// `Import from file`
  String get universalImportFromFile {
    return Intl.message(
      'Import from file',
      name: 'universalImportFromFile',
      desc: '',
      args: [],
    );
  }

  /// `Clash YAML / sing-box JSON / link text`
  String get universalImportFromFileDesc {
    return Intl.message(
      'Clash YAML / sing-box JSON / link text',
      name: 'universalImportFromFileDesc',
      desc: '',
      args: [],
    );
  }

  /// `Choose a file`
  String get universalImportPickFile {
    return Intl.message(
      'Choose a file',
      name: 'universalImportPickFile',
      desc: '',
      args: [],
    );
  }

  /// `Parse pasted text`
  String get universalImportFromPaste {
    return Intl.message(
      'Parse pasted text',
      name: 'universalImportFromPaste',
      desc: '',
      args: [],
    );
  }

  /// `Paste the content, then tap “Parse text”`
  String get universalImportFromPasteDesc {
    return Intl.message(
      'Paste the content, then tap “Parse text”',
      name: 'universalImportFromPasteDesc',
      desc: '',
      args: [],
    );
  }

  /// `Parse text`
  String get universalImportParseText {
    return Intl.message(
      'Parse text',
      name: 'universalImportParseText',
      desc: '',
      args: [],
    );
  }

  /// `Paste configuration text…`
  String get universalImportPasteHint {
    return Intl.message(
      'Paste configuration text…',
      name: 'universalImportPasteHint',
      desc: '',
      args: [],
    );
  }

  /// `Profile name`
  String get universalImportNameLabel {
    return Intl.message(
      'Profile name',
      name: 'universalImportNameLabel',
      desc: '',
      args: [],
    );
  }

  /// `Vessel import`
  String get universalImportDefaultLabel {
    return Intl.message(
      'Vessel import',
      name: 'universalImportDefaultLabel',
      desc: '',
      args: [],
    );
  }

  /// `Routing template`
  String get universalImportTemplateLabel {
    return Intl.message(
      'Routing template',
      name: 'universalImportTemplateLabel',
      desc: '',
      args: [],
    );
  }

  /// `Vessel default`
  String get routingTemplateDefault {
    return Intl.message(
      'Vessel default',
      name: 'routingTemplateDefault',
      desc: '',
      args: [],
    );
  }

  /// `Keep original configuration`
  String get routingTemplateKeepOriginal {
    return Intl.message(
      'Keep original configuration',
      name: 'routingTemplateKeepOriginal',
      desc: '',
      args: [],
    );
  }

  /// `Parse result`
  String get universalImportPreviewTitle {
    return Intl.message(
      'Parse result',
      name: 'universalImportPreviewTitle',
      desc: '',
      args: [],
    );
  }

  /// `On Android, the sing-box VPN runtime takes over.`
  String get universalImportAndroidNote {
    return Intl.message(
      'On Android, the sing-box VPN runtime takes over.',
      name: 'universalImportAndroidNote',
      desc: '',
      args: [],
    );
  }

  /// `Confirm import`
  String get universalImportConfirm {
    return Intl.message(
      'Confirm import',
      name: 'universalImportConfirm',
      desc: '',
      args: [],
    );
  }

  /// `Export sing-box configuration`
  String get universalImportExportSingBox {
    return Intl.message(
      'Export sing-box configuration',
      name: 'universalImportExportSingBox',
      desc: '',
      args: [],
    );
  }

  /// `After a successful parse, confirm the import here.`
  String get universalImportConfirmHint {
    return Intl.message(
      'After a successful parse, confirm the import here.',
      name: 'universalImportConfirmHint',
      desc: '',
      args: [],
    );
  }

  /// `No nodes could be parsed. Check the content format.`
  String get universalImportNoNodes {
    return Intl.message(
      'No nodes could be parsed. Check the content format.',
      name: 'universalImportNoNodes',
      desc: '',
      args: [],
    );
  }

  /// `Could not parse: {error}. Please check that the content is complete and correctly formatted, then try again.`
  String universalImportParseFailed(Object error) {
    return Intl.message(
      'Could not parse: $error. Please check that the content is complete and correctly formatted, then try again.',
      name: 'universalImportParseFailed',
      desc: '',
      args: [error],
    );
  }

  /// `Enter a subscription URL first.`
  String get universalImportUrlEmpty {
    return Intl.message(
      'Enter a subscription URL first.',
      name: 'universalImportUrlEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Subscription download failed: {error}. Please check the link and the network, then try again.`
  String universalImportDownloadFailed(Object error) {
    return Intl.message(
      'Subscription download failed: $error. Please check the link and the network, then try again.',
      name: 'universalImportDownloadFailed',
      desc: '',
      args: [error],
    );
  }

  /// `Could not read the file: {error}. Please make sure the file has not been moved or locked, then choose it again.`
  String universalImportFileReadFailed(Object error) {
    return Intl.message(
      'Could not read the file: $error. Please make sure the file has not been moved or locked, then choose it again.',
      name: 'universalImportFileReadFailed',
      desc: '',
      args: [error],
    );
  }

  /// `There are no nodes to import.`
  String get universalImportNoNodesToImport {
    return Intl.message(
      'There are no nodes to import.',
      name: 'universalImportNoNodesToImport',
      desc: '',
      args: [],
    );
  }

  /// `Import failed: {error}. Please check the config and try again. If it still fails, check the logs.`
  String universalImportFailed(Object error) {
    return Intl.message(
      'Import failed: $error. Please check the config and try again. If it still fails, check the logs.',
      name: 'universalImportFailed',
      desc: '',
      args: [error],
    );
  }

  /// `Export failed: {error}. Please make sure the destination is writable, then try again.`
  String universalImportExportFailed(Object error) {
    return Intl.message(
      'Export failed: $error. Please make sure the destination is writable, then try again.',
      name: 'universalImportExportFailed',
      desc: '',
      args: [error],
    );
  }

  /// `Detected: {format}, {count} node(s)`
  String universalImportDetected(Object format, Object count) {
    return Intl.message(
      'Detected: $format, $count node(s)',
      name: 'universalImportDetected',
      desc: '',
      args: [format, count],
    );
  }

  /// `, unsupported: {items}`
  String universalImportUnsupportedSuffix(Object items) {
    return Intl.message(
      ', unsupported: $items',
      name: 'universalImportUnsupportedSuffix',
      desc: '',
      args: [items],
    );
  }

  /// `, skipped: {items}`
  String universalImportSkippedSuffix(Object items) {
    return Intl.message(
      ', skipped: $items',
      name: 'universalImportSkippedSuffix',
      desc: '',
      args: [items],
    );
  }

  /// `; native configurations are saved as-is, without conversion, and routing templates do not apply`
  String get universalImportNativeNote {
    return Intl.message(
      '; native configurations are saved as-is, without conversion, and routing templates do not apply',
      name: 'universalImportNativeNote',
      desc: '',
      args: [],
    );
  }

  /// `, `
  String get universalImportListSeparator {
    return Intl.message(
      ', ',
      name: 'universalImportListSeparator',
      desc: '',
      args: [],
    );
  }

  /// `Export cancelled.`
  String get universalImportExportCancelled {
    return Intl.message(
      'Export cancelled.',
      name: 'universalImportExportCancelled',
      desc: '',
      args: [],
    );
  }

  /// `sing-box configuration saved to {uri}`
  String universalImportExportSaved(Object uri) {
    return Intl.message(
      'sing-box configuration saved to $uri',
      name: 'universalImportExportSaved',
      desc: '',
      args: [uri],
    );
  }

  /// `, not translated: {items}`
  String universalImportUntranslatedSuffix(Object items) {
    return Intl.message(
      ', not translated: $items',
      name: 'universalImportUntranslatedSuffix',
      desc: '',
      args: [items],
    );
  }

  /// `Android sing-box VPN runtime`
  String get androidSingBoxRuntimeStatus {
    return Intl.message(
      'Android sing-box VPN runtime',
      name: 'androidSingBoxRuntimeStatus',
      desc: '',
      args: [],
    );
  }

  /// `Binary: {path}`
  String binaryPathLabel(Object path) {
    return Intl.message(
      'Binary: $path',
      name: 'binaryPathLabel',
      desc: '',
      args: [path],
    );
  }

  /// `Downloading sing-box…`
  String get downloadingSingBox {
    return Intl.message(
      'Downloading sing-box…',
      name: 'downloadingSingBox',
      desc: '',
      args: [],
    );
  }

  /// `{base} (via {route})`
  String downloadViaRoute(Object base, Object route) {
    return Intl.message(
      '$base (via $route)',
      name: 'downloadViaRoute',
      desc: '',
      args: [base, route],
    );
  }

  /// `Running core`
  String get runningCore {
    return Intl.message(
      'Running core',
      name: 'runningCore',
      desc: '',
      args: [],
    );
  }

  /// `No profile selected`
  String get noProfileSelected {
    return Intl.message(
      'No profile selected',
      name: 'noProfileSelected',
      desc: '',
      args: [],
    );
  }

  /// `On Android, the sing-box VPN runtime takes over.`
  String get profileCoreAndroidNote {
    return Intl.message(
      'On Android, the sing-box VPN runtime takes over.',
      name: 'profileCoreAndroidNote',
      desc: '',
      args: [],
    );
  }

  /// `On Windows, sing-box runs as a subprocess, so place its binary first.`
  String get profileCoreWindowsNote {
    return Intl.message(
      'On Windows, sing-box runs as a subprocess, so place its binary first.',
      name: 'profileCoreWindowsNote',
      desc: '',
      args: [],
    );
  }

  /// `Importing profile…`
  String get importingProfile {
    return Intl.message(
      'Importing profile…',
      name: 'importingProfile',
      desc: '',
      args: [],
    );
  }

  /// `Imported “{label}”: {nodes} node(s), {rules} rule(s).`
  String profileImportedSummary(Object label, Object nodes, Object rules) {
    return Intl.message(
      'Imported “$label”: $nodes node(s), $rules rule(s).',
      name: 'profileImportedSummary',
      desc: '',
      args: [label, nodes, rules],
    );
  }

  /// `Imported “{label}” (node and rule counts unknown).`
  String profileImportedSummaryUnknown(Object label) {
    return Intl.message(
      'Imported “$label” (node and rule counts unknown).',
      name: 'profileImportedSummaryUnknown',
      desc: '',
      args: [label],
    );
  }

  /// `It is now the current profile. Tap the ring on the home screen to connect.`
  String get profileImportedNextStepCurrent {
    return Intl.message(
      'It is now the current profile. Tap the ring on the home screen to connect.',
      name: 'profileImportedNextStepCurrent',
      desc: '',
      args: [],
    );
  }

  /// `Select it on the profiles page to use it.`
  String get profileImportedNextStepOther {
    return Intl.message(
      'Select it on the profiles page to use it.',
      name: 'profileImportedNextStepOther',
      desc: '',
      args: [],
    );
  }

  /// `Imported {count} profile(s).`
  String profilesImportedCount(Object count) {
    return Intl.message(
      'Imported $count profile(s).',
      name: 'profilesImportedCount',
      desc: '',
      args: [count],
    );
  }

  /// `First step: import a subscription link or a config file.`
  String get firstRunImportHint {
    return Intl.message(
      'First step: import a subscription link or a config file.',
      name: 'firstRunImportHint',
      desc: '',
      args: [],
    );
  }

  /// `Outbound probe failed`
  String get outboundProbeFailed {
    return Intl.message(
      'Outbound probe failed',
      name: 'outboundProbeFailed',
      desc: '',
      args: [],
    );
  }

  /// `The core is still running; the probe target may be unreachable. Retry the probe, or switch nodes and try again.`
  String get outboundProbeFailedNextStep {
    return Intl.message(
      'The core is still running; the probe target may be unreachable. Retry the probe, or switch nodes and try again.',
      name: 'outboundProbeFailedNextStep',
      desc: '',
      args: [],
    );
  }

  /// `Retry probe`
  String get retryProbe {
    return Intl.message('Retry probe', name: 'retryProbe', desc: '', args: []);
  }

  /// `Captured by default. The latest {count} entries are kept in memory and cleared when the app restarts. Credentials are masked in the list and in exports.`
  String logsRetentionNote(Object count) {
    return Intl.message(
      'Captured by default. The latest $count entries are kept in memory and cleared when the app restarts. Credentials are masked in the list and in exports.',
      name: 'logsRetentionNote',
      desc: '',
      args: [count],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'es'),
      Locale.fromSubtags(languageCode: 'fr'),
      Locale.fromSubtags(languageCode: 'ja'),
      Locale.fromSubtags(languageCode: 'ko'),
      Locale.fromSubtags(languageCode: 'ru'),
      Locale.fromSubtags(languageCode: 'zh', countryCode: 'CN'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<AppLocalizations> load(Locale locale) => AppLocalizations.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
