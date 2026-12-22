import 'dart:async';
import 'dart:io';

import 'package:alchemist/alchemist.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Golden CI alchemist: font Roboto nyata, platform goldens mati
/// (render macOS tidak deterministik antar mesin).
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final loader = FontLoader('Roboto');
  for (final berat in ['Regular', 'Medium', 'Bold']) {
    final bytes = await File('test/fonts/Roboto-$berat.ttf').readAsBytes();
    loader.addFont(Future.value(ByteData.sublistView(bytes)));
  }
  await loader.load();
  await AlchemistConfig.runWithConfig(
    config: const AlchemistConfig(
      platformGoldensConfig: PlatformGoldensConfig(enabled: false),
      // Toleransi 5% piksel: rasterisasi tepi glyph berbeda macOS vs Linux
      // (terukur 0,4–3,2% pada CI pertama); layout tetap dijaga tes widget.
      ciGoldensConfig: CiGoldensConfig(obscureText: false, diffThreshold: 0.05),
    ),
    run: testMain,
  );
}
