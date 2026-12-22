import 'package:flutter/widgets.dart';

/// Bukan web: captcha tidak pernah dirender (docs/06 P-01).
class Captcha extends StatelessWidget {
  const new({
    required this.onToken,
    required this.siteKey,
    this.resetSignal = 0,
    super.key,
  });

  final void Function(String token) onToken;
  final String siteKey;
  final int resetSignal;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
