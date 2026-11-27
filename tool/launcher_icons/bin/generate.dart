import 'dart:io';

import 'package:flutter_launcher_icons/main.dart' as launcher;

Future<void> main() async {
  Directory.current = File.fromUri(Platform.script).parent.parent.parent.parent;
  await launcher.createIconsFromArguments([]);
}
