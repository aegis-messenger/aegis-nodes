import 'dart:convert';
import 'dart:io';

import 'package:aegis/node_directory.dart';

bool isPublicNodeIp(InternetAddress ip) {
  final b = ip.rawAddress;
  return ip.type == InternetAddressType.IPv4 &&
      publicAddress(ip) &&
      !(b[0] == 192 && b[1] == 0 && b[2] == 2) &&
      !(b[0] == 192 && b[1] == 88 && b[2] == 99) &&
      !(b[0] == 198 && b[1] == 51 && b[2] == 100) &&
      !(b[0] == 203 && b[1] == 0 && b[2] == 113);
}

void main(List<String> args) {
  final entries = jsonDecode(File(args.single).readAsStringSync());
  final automatic = parseDirectory(entries);
  final manual = manualDirectoryNodes(entries);
  final ips = entries['httpsIpNodes'] ?? [];
  if (ips is! List || automatic.length + manual.length + ips.length > 12) {
    throw const FormatException('Invalid directory size');
  }
  final https = <String>{};
  for (final raw in ips) {
    final uri = raw is String ? Uri.tryParse(raw) : null;
    final ip = uri == null ? null : InternetAddress.tryParse(uri.host);
    if (uri == null ||
        uri.scheme != 'https' ||
        ip == null ||
        ip.address != uri.host ||
        !isPublicNodeIp(ip) ||
        uri.port < 1 ||
        uri.port > 65535 ||
        (raw != uri.origin && raw != '${uri.origin}/')) {
      throw const FormatException(
        'Expected an HTTPS origin with a public IPv4 address',
      );
    }
    https.add(uri.origin);
  }
  if (automatic.length != entries['nodes'].length ||
      manual.length != (entries['manualNodes'] as List? ?? []).length ||
      https.length != ips.length) {
    throw const FormatException('Duplicate directory entry');
  }
  stdout.writeln(
    'DNS/onion: ${automatic.length}. HTTPS IPv4: ${https.length}. Manual HTTP: ${manual.length}.',
  );
}
