/// Masks credentials at ingestion, so page, copy, and export stay clean
/// by construction; hosts and paths remain readable for diagnosis.
String redactLogText(String text) {
  var result = text.replaceAllMapped(_proxyUri, (match) {
    return '${match.group(1)}://<redacted>';
  });
  result = result.replaceAllMapped(_urlUserinfo, (match) {
    return '${match.group(1)}://<redacted>@';
  });
  result = result.replaceAllMapped(_urlQuery, (match) {
    return '${match.group(1)}?<redacted>';
  });
  result = result.replaceAllMapped(_keyValue, (match) {
    return '${match.group(1)}<redacted>';
  });
  result = result.replaceAllMapped(_bearer, (match) {
    return '${match.group(1)} <redacted>';
  });
  result = result.replaceAll(_uuid, '<redacted-uuid>');
  return result;
}

final _proxyUri = RegExp(
  r'\b(ss|ssr|vmess|vless|trojan|hysteria2?|tuic|wireguard|socks5?)://\S+',
  caseSensitive: false,
);

final _urlUserinfo = RegExp(r'\b([a-z][a-z0-9+.-]*)://[^/\s@]+@');

final _urlQuery = RegExp(r'(\b[a-z][a-z0-9+.-]*://[^\s?#]+)\?[^\s#]*');

final _keyValue = RegExp(
  r'''("?(?:password|passwd|pwd|secret|token|uuid|private[-_ ]?key|'''
  r'''authorization|cookie|api[-_ ]?key|access[-_ ]?key|auth)"?\s*[:=]\s*)'''
  r'''("[^"]*"|'[^']*'|\S+)''',
  caseSensitive: false,
);

final _bearer = RegExp(r'\b(Bearer)\s+\S+', caseSensitive: false);

final _uuid = RegExp(
  r'\b[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}\b',
  caseSensitive: false,
);
