import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smarthaul/app/router.dart';
import 'package:smarthaul/app/theme/theme.dart';

class AplikasiSmartHaul extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'SmartHaul',
      theme: tema(Brightness.light),
      darkTheme: tema(Brightness.dark),
      routerConfig: ref.watch(routerProvider),
      debugShowCheckedModeBanner: false,
    );
  }
}

/// Titik masuk bersama main_{dev,staging,prod}.dart.
/// Flavor selain dev wajib menyertakan --dart-define=API_BASE.
void bootstrap({required String flavor}) {
  const base = String.fromEnvironment('API_BASE');
  if (flavor != 'dev' && base.isEmpty) {
    throw StateError(
      'API_BASE wajib diisi lewat --dart-define untuk flavor $flavor.',
    );
  }
  runApp(const ProviderScope(child: AplikasiSmartHaul()));
}
