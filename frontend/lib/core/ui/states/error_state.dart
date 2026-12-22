import 'package:flutter/material.dart';
import 'package:smarthaul/app/theme/tokens.dart';
import 'package:smarthaul/core/errors/error_text.dart';

/// Pesan galat dari kontrak / ErrorText, tidak pernah toString exception.
class ErrorState extends StatelessWidget {
  const new({
    required this.pesan,
    this.onCobaLagi,
    this.ikon = Icons.wifi_off,
    super.key,
  });

  /// Untuk operasi online-only yang melewati 10 detik (docs/26).
  const new butuhSinyal({this.onCobaLagi, super.key})
      : pesan = ErrorText.jaringan,
        ikon = Icons.wifi_off;

  final String pesan;
  final VoidCallback? onCobaLagi;
  final IconData ikon;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Token.spasiHalaman),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(ikon, size: 48, color: skema.error),
            const SizedBox(height: Token.spasiHalaman),
            Text(
              pesan,
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            if (onCobaLagi != null) ...[
              const SizedBox(height: Token.spasiHalaman),
              FilledButton.tonal(
                onPressed: onCobaLagi,
                child: const Text('Coba lagi'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
