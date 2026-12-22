import 'package:flutter/material.dart';
import 'package:smarthaul/app/theme/tokens.dart';

/// Label selalu tampak; pesan validasi di bawah field (docs/26).
class FieldFormulir extends StatelessWidget {
  const new({
    required this.label,
    required this.controller,
    this.obscure = false,
    this.validator,
    this.keyboardType,
    this.enabled = true,
    super.key,
  });

  final String label;
  final TextEditingController controller;
  final bool obscure;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Token.spasiHalaman),
      child: TextFormField(
        controller: controller,
        obscureText: obscure,
        enabled: enabled,
        keyboardType: keyboardType,
        decoration: InputDecoration(labelText: label),
        validator: validator,
      ),
    );
  }
}
