import 'dart:convert';
import 'dart:io';
import 'package:aegis/node_directory.dart';

void main(List<String> args) {
  final entries = jsonDecode(File(args.single).readAsStringSync());
  final automatic = parseDirectory(entries);
  final manual = manualDirectoryNodes(entries);
  if (automatic.length != entries['nodes'].length ||
      manual.length != (entries['manualNodes'] as List? ?? []).length) {
    throw const FormatException('Duplicate directory entry');
  }
  stdout.writeln('Automatic nodes: ${automatic.length}. Manual nodes: ${manual.length}.');
}
