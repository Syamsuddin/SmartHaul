// dart:html/dart:js dipakai sengaja: paket `web` belum ada di docs/09.
// ignore_for_file: deprecated_member_use, avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'dart:js' as js;
import 'dart:js_interop';
import 'dart:ui_web' as ui_web;

import 'package:flutter/widgets.dart';

/// reCAPTCHA v2 explicit render untuk dasbor web (docs/06 P-01).
/// Hanya dimuat di web; HP tidak pernah melihat captcha.
class Captcha extends StatefulWidget {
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
  State<Captcha> createState() => _CaptchaState();
}

class _CaptchaState extends State<Captcha> {
  late final String _viewId;
  int? _widgetId;

  @override
  void initState() {
    super.initState();
    _viewId = 'recaptcha-${identityHashCode(this)}';
    ui_web.platformViewRegistry.registerViewFactory(_viewId, (int id) {
      return html.DivElement()..id = 'recaptcha-$id';
    });
    _siapkan();
  }

  void _siapkan() {
    final grecaptcha = js.context['grecaptcha'] as js.JsObject?;
    if (grecaptcha != null) {
      _render(grecaptcha);
      return;
    }
    final skrip = html.ScriptElement()
      ..src = 'https://www.google.com/recaptcha/api.js?render=explicit'
      ..async = true
      ..onLoad.listen((_) {
        final g = js.context['grecaptcha'] as js.JsObject?;
        if (g != null) _render(g);
      });
    html.document.head!.append(skrip);
  }

  void _render(js.JsObject grecaptcha) {
    _widgetId = grecaptcha.callMethod('render', [
      'recaptcha-$_viewId',
      js.JsObject.jsify({
        'sitekey': widget.siteKey,
        'callback': widget.onToken.toJS,
        'expired-callback': (() => widget.onToken('')).toJS,
      }),
    ]) as int?;
  }

  @override
  void didUpdateWidget(Captcha oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.resetSignal != widget.resetSignal) _reset();
  }

  void _reset() {
    final g = js.context['grecaptcha'] as js.JsObject?;
    if (g != null && _widgetId != null) {
      g.callMethod('reset', [_widgetId]);
      widget.onToken('');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: 78, child: HtmlElementView(viewType: _viewId));
  }
}
