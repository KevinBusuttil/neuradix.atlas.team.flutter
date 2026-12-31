import 'package:flutter/material.dart';
import '../../platform/core_ui/mercantis_core_ui.dart';

/// Team's visual system. Solo retains its existing theme until its UX work.
abstract final class TeamTheme {
  static ThemeData light() => _build(Brightness.light);
  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final base = dark ? MercantisTheme.dark() : MercantisTheme.light();
    final scheme = base.colorScheme.copyWith(
      primary: Color(dark ? 0xFF91AEFF : 0xFF2453D4),
      onPrimary: Color(dark ? 0xFF15171C : 0xFFFFFFFF),
      primaryContainer: Color(dark ? 0xFF242F50 : 0xFFE9EEFF),
      onPrimaryContainer: Color(dark ? 0xFF91AEFF : 0xFF2453D4),
      surface: Color(dark ? 0xFF191B20 : 0xFFFFFFFF),
      surfaceContainerLow: Color(dark ? 0xFF101114 : 0xFFF6F7F9),
      surfaceContainerHighest: Color(dark ? 0xFF252830 : 0xFFF0F2F5),
      onSurface: Color(dark ? 0xFFF3F4F7 : 0xFF141519),
      onSurfaceVariant: Color(dark ? 0xFFABB2BF : 0xFF626B78),
      outlineVariant: Color(dark ? 0xFF343944 : 0xFFE0E4EB),
      error: Color(dark ? 0xFFFFB0BD : 0xFFAD3545),
      errorContainer: Color(dark ? 0xFF45242D : 0xFFFFE9EE),
      onErrorContainer: Color(dark ? 0xFFFFB0BD : 0xFFAD3545),
    );
    final text = base.textTheme.apply(
      fontFamily: 'DM Sans',
      bodyColor: scheme.onSurface,
      displayColor: scheme.onSurface,
    );
    return base.copyWith(
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surfaceContainerLow,
      textTheme: text.copyWith(
        headlineLarge: text.headlineLarge
            ?.copyWith(fontSize: 32, fontWeight: FontWeight.w700),
        titleLarge: text.titleLarge
            ?.copyWith(fontSize: 22, fontWeight: FontWeight.w700),
        titleMedium: text.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        bodyLarge: text.bodyLarge?.copyWith(fontSize: 16),
      ),
      primaryTextTheme: base.primaryTextTheme.apply(fontFamily: 'DM Sans'),
      extensions: [AtlasColors.fromColorScheme(scheme)],
      appBarTheme: base.appBarTheme.copyWith(
        backgroundColor: scheme.surfaceContainerLow,
        foregroundColor: scheme.onSurface,
        titleTextStyle: text.titleLarge,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      cardTheme: base.cardTheme.copyWith(
        color: scheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
        backgroundColor: Color(dark ? 0xFFEFF1F6 : 0xFF17191E),
        foregroundColor: Color(dark ? 0xFF15171C : 0xFFFFFFFF),
        minimumSize: const Size(48, 48),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: const StadiumBorder(),
        textStyle:
            const TextStyle(fontFamily: 'DM Sans', fontWeight: FontWeight.w700),
      )),
      outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
        minimumSize: const Size(48, 48),
        shape: const StadiumBorder(),
        foregroundColor: scheme.onSurface,
        side: BorderSide(color: scheme.outlineVariant),
        textStyle:
            const TextStyle(fontFamily: 'DM Sans', fontWeight: FontWeight.w700),
      )),
      textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
        minimumSize: const Size(48, 48),
        shape: const StadiumBorder(),
        foregroundColor: scheme.primary,
        textStyle:
            const TextStyle(fontFamily: 'DM Sans', fontWeight: FontWeight.w700),
      )),
      iconButtonTheme: IconButtonThemeData(
          style: IconButton.styleFrom(
        minimumSize: const Size(48, 48),
        foregroundColor: scheme.onSurfaceVariant,
      )),
      inputDecorationTheme: base.inputDecorationTheme.copyWith(
        fillColor: scheme.surfaceContainerHighest,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: scheme.primary, width: 2)),
      ),
      navigationBarTheme: base.navigationBarTheme.copyWith(
        backgroundColor: scheme.surface,
        indicatorColor: scheme.primaryContainer,
        labelTextStyle: WidgetStateProperty.resolveWith(
            (states) => text.labelMedium?.copyWith(
                  color: states.contains(WidgetState.selected)
                      ? scheme.primary
                      : scheme.onSurfaceVariant,
                  fontWeight: states.contains(WidgetState.selected)
                      ? FontWeight.w700
                      : FontWeight.w400,
                )),
        iconTheme: WidgetStateProperty.resolveWith((states) => IconThemeData(
              color: states.contains(WidgetState.selected)
                  ? scheme.primary
                  : scheme.onSurfaceVariant,
            )),
      ),
      dividerTheme: base.dividerTheme.copyWith(color: scheme.outlineVariant),
    );
  }
}
