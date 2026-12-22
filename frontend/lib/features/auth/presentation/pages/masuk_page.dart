import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:smarthaul/app/theme/tokens.dart';
import 'package:smarthaul/core/auth/sesi_provider.dart';
import 'package:smarthaul/core/errors/error_text.dart';
import 'package:smarthaul/core/errors/galat_api.dart';
import 'package:smarthaul/core/sync/sync_provider.dart';
import 'package:smarthaul/core/ui/widgets/captcha.dart';
import 'package:smarthaul/core/ui/widgets/field_formulir.dart';

/// Halaman Masuk (docs/26 pola autentikasi). Captcha hanya di web;
/// 429 → hitung mundur dari coba_lagi_detik (docs/23 P2).
class MasukPage extends ConsumerStatefulWidget {
  const new({this.webOverride, this.captchaBuilder, super.key});

  final bool? webOverride;
  final Widget Function(void Function(String token) onToken)? captchaBuilder;

  @override
  ConsumerState<MasukPage> createState() => _MasukPageState();
}

class _MasukPageState extends ConsumerState<MasukPage> {
  static const _kunciSitus = String.fromEnvironment(
    'RECAPTCHA_SITE_KEY',
    // Kunci uji resmi Google (selalu lolos) untuk dev; T-09 docs/02.
    defaultValue: '6LeIxAcTAAAAAJcZVRqyHh71UMIEGNQ_MXjiZKhI',
  );

  final _form = GlobalKey<FormState>();
  final _login = TextEditingController();
  final _sandi = TextEditingController();
  Timer? _timer;
  int _hitungMundur = 0;
  int _resetCaptcha = 0;
  String _captchaToken = '';
  String? _pesanGalat;
  bool _sedangKirim = false;
  bool _menujuBeranda = false;

  bool get _web => widget.webOverride ?? kIsWeb;

  @override
  void dispose() {
    _timer?.cancel();
    _login.dispose();
    _sandi.dispose();
    super.dispose();
  }

  void _mulaiHitungMundur(int detik) {
    _timer?.cancel();
    setState(() => _hitungMundur = detik);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      setState(() => _hitungMundur--);
      if (_hitungMundur <= 0) t.cancel();
    });
  }

  Future<void> _kirim() async {
    if (!_form.currentState!.validate()) return;
    if (_web && _captchaToken.isEmpty) {
      setState(() => _pesanGalat = 'Selesaikan captcha terlebih dahulu.');
      return;
    }
    setState(() {
      _sedangKirim = true;
      _pesanGalat = null;
    });
    await ref.read(sesiProvider.notifier).masuk(
          login: _login.text.trim(),
          password: _sandi.text,
          captcha: _web ? _captchaToken : null,
        );
    if (mounted) setState(() => _sedangKirim = false);
  }

  Future<void> _setelahMasuk() async {
    if (!_web) {
      final progres = ValueNotifier<(int, int)>((0, 13));
      unawaited(
        showDialog<void>(
          context: context,
          barrierDismissible: false,
          builder: (_) => AlertDialog(
            title: const Text('Mengambil data'),
            content: ValueListenableBuilder<(int, int)>(
              valueListenable: progres,
              builder: (_, nilai, _) => Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: Token.spasiHalaman),
                  Text('${nilai.$1} dari ${nilai.$2} koleksi'),
                ],
              ),
            ),
          ),
        ),
      );
      try {
        final worker = await ref.read(syncWorkerProvider.future);
        await worker?.pullAwal(progres: (s, t) => progres.value = (s, t));
      } on GalatApi catch (_) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text(ErrorText.dataBelumLengkap)),
          );
        }
      }
      if (mounted) {
        Navigator.of(context, rootNavigator: true).pop();
        progres.dispose();
      }
    }
    if (mounted) context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(sesiProvider, (sebelum, sesudah) {
      if (sesudah is AsyncError) {
        final g = sesudah.error;
        if (g is GalatApi) {
          setState(() => _pesanGalat = g.message);
          if (g.terlaluSering) {
            _mulaiHitungMundur(g.cobaLagiDetik ?? 30);
            setState(() => _resetCaptcha++);
          }
        } else {
          setState(() => _pesanGalat = ErrorText.generik);
        }
      }
      if (sesudah.value != null &&
          sebelum?.value == null &&
          !_menujuBeranda) {
        _menujuBeranda = true;
        unawaited(_setelahMasuk());
      }
    });

    final skema = Theme.of(context).colorScheme;
    final terkunci = _sedangKirim || _hitungMundur > 0;
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(Token.spasiHalaman),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Form(
              key: _form,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'SmartHaul',
                    style: Theme.of(context).textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: Token.spasiSatuan * 2),
                  Text(
                    'Masuk untuk melanjutkan',
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: Token.spasiHalaman * 2),
                  FieldFormulir(
                    label: 'Username atau email',
                    controller: _login,
                    enabled: !terkunci,
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Wajib diisi.' : null,
                  ),
                  FieldFormulir(
                    label: 'Kata sandi',
                    controller: _sandi,
                    obscure: true,
                    enabled: !terkunci,
                    validator: (v) =>
                        (v == null || v.isEmpty) ? 'Wajib diisi.' : null,
                  ),
                  if (_web) ...[
                    if (widget.captchaBuilder != null)
                      widget.captchaBuilder!((token) {
                        setState(() => _captchaToken = token);
                      })
                    else
                      Captcha(
                        siteKey: _kunciSitus,
                        resetSignal: _resetCaptcha,
                        onToken: (token) {
                          setState(() => _captchaToken = token);
                        },
                      ),
                    const SizedBox(height: Token.spasiHalaman),
                  ],
                  if (_pesanGalat != null) ...[
                    Text(
                      _pesanGalat!,
                      style: TextStyle(color: skema.error),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: Token.spasiHalaman),
                  ],
                  if (_hitungMundur > 0) ...[
                    Text(
                      'Coba lagi dalam $_hitungMundur detik',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: Token.spasiHalaman),
                  ],
                  FilledButton(
                    onPressed: terkunci ? null : _kirim,
                    child: _sedangKirim
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Masuk'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
