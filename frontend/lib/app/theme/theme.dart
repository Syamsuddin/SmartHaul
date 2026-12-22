import 'package:flutter/material.dart';
import 'package:smarthaul/app/theme/tokens.dart';

/// Material 3 standar dari seed (docs/26); Roboto bawaan M3.
ThemeData tema(Brightness kecerahan) {
  final skema = ColorScheme.fromSeed(
    seedColor: Token.seed,
    brightness: kecerahan,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: skema,
    scaffoldBackgroundColor: kecerahan == Brightness.light
        ? Token.surfaceTerang
        : Token.surfaceGelap,
    cardTheme: CardThemeData(
      elevation: Token.elevasiKartu,
      margin: const EdgeInsets.all(Token.jarakKartu / 2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Token.radiusKartu),
      ),
    ),
    dialogTheme: DialogThemeData(
      elevation: Token.elevasiDialog,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Token.radiusKartu),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(Token.sentuhMinimum, Token.sentuhMinimum),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Token.radiusTombol),
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(Token.sentuhMinimum, Token.sentuhMinimum),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Token.radiusTombol),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        minimumSize: const Size(Token.sentuhMinimum, Token.sentuhMinimum),
      ),
    ),
    chipTheme: ChipThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Token.radiusChip),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(Token.radiusChip),
      ),
    ),
    navigationBarTheme: const NavigationBarThemeData(height: 64),
    materialTapTargetSize: MaterialTapTargetSize.padded,
  );
}
