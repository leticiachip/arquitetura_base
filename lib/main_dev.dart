import 'package:flutter/material.dart';

import 'app_print.dart';
import 'core/flavors/flavors.dart';
import 'main.dart' as main_common;

Future<void> main() async {
  Flavor.flavorType = FlavorTypes.dev;
  appPrint = (message) => debugPrint("$message"); // Habilita prints no dev
  main_common.main();
}
