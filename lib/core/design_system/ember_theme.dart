import 'package:flutter/material.dart';

abstract final class AppSpacing {
  static const double small = 8, inset = 16, section = 24;
}

abstract final class AppRadius {
  static const double chip = 8, control = 12, card = 16, dialog = 24;
}

abstract final class AppSize {
  static const double touch = 48, glyph = 24, progress = 8;
}

class Tone {
  const Tone(this.color, this.onColor, this.container, this.onContainer);
  final Color color, onColor, container, onContainer;
  Tone lerp(Tone other, double t) => Tone(
    Color.lerp(color, other.color, t)!,
    Color.lerp(onColor, other.onColor, t)!,
    Color.lerp(container, other.container, t)!,
    Color.lerp(onContainer, other.onContainer, t)!,
  );
}

class FeedbackColors extends ThemeExtension<FeedbackColors> {
  const FeedbackColors({
    required this.success,
    required this.warning,
    required this.danger,
    required this.info,
  });
  final Tone success, warning, danger, info;
  @override
  FeedbackColors copyWith({
    Tone? success,
    Tone? warning,
    Tone? danger,
    Tone? info,
  }) => FeedbackColors(
    success: success ?? this.success,
    warning: warning ?? this.warning,
    danger: danger ?? this.danger,
    info: info ?? this.info,
  );
  @override
  FeedbackColors lerp(FeedbackColors? other, double t) => other == null
      ? this
      : FeedbackColors(
          success: success.lerp(other.success, t),
          warning: warning.lerp(other.warning, t),
          danger: danger.lerp(other.danger, t),
          info: info.lerp(other.info, t),
        );
}

TextStyle _style(String family, double size, FontWeight weight, double line) =>
    TextStyle(
      fontFamily: family,
      fontSize: size,
      fontWeight: weight,
      height: line / size,
      letterSpacing: 0,
    );
final codeStyle = _style('JetBrains Mono', 14, FontWeight.w400, 22);
final _type = TextTheme(
  displayLarge: _style('Space Grotesk', 48, FontWeight.w700, 56),
  displayMedium: _style('Space Grotesk', 40, FontWeight.w700, 48),
  displaySmall: _style('Space Grotesk', 36, FontWeight.w600, 44),
  headlineLarge: _style('Space Grotesk', 32, FontWeight.w600, 40),
  headlineMedium: _style('Space Grotesk', 28, FontWeight.w600, 36),
  headlineSmall: _style('Space Grotesk', 24, FontWeight.w600, 32),
  titleLarge: _style('Space Grotesk', 22, FontWeight.w600, 28),
  titleMedium: _style('Inter', 16, FontWeight.w600, 24),
  titleSmall: _style('Inter', 14, FontWeight.w600, 20),
  bodyLarge: _style('Inter', 16, FontWeight.w400, 24),
  bodyMedium: _style('Inter', 14, FontWeight.w400, 20),
  bodySmall: _style('Inter', 12, FontWeight.w400, 18),
  labelLarge: _style('Inter', 14, FontWeight.w600, 20),
  labelMedium: _style('Inter', 12, FontWeight.w500, 16),
  labelSmall: _style('Inter', 11, FontWeight.w500, 16),
);

ThemeData emberTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  final feedback = dark
      ? const FeedbackColors(
          success: Tone(
            Color(0xff4ADE80),
            Color(0xff052E16),
            Color(0xff142D20),
            Color(0xffBBF7D0),
          ),
          warning: Tone(
            Color(0xffFACC15),
            Color(0xff322600),
            Color(0xff30280F),
            Color(0xffFDE68A),
          ),
          danger: Tone(
            Color(0xffF87171),
            Color(0xff450A0A),
            Color(0xff351A1A),
            Color(0xffFECACA),
          ),
          info: Tone(
            Color(0xff60A5FA),
            Color(0xff082344),
            Color(0xff14263B),
            Color(0xffBFDBFE),
          ),
        )
      : const FeedbackColors(
          success: Tone(
            Color(0xff15803D),
            Color(0xffFFFFFF),
            Color(0xffDCFCE7),
            Color(0xff166534),
          ),
          warning: Tone(
            Color(0xffA16207),
            Color(0xffFFFFFF),
            Color(0xffFEF3C7),
            Color(0xff854D0E),
          ),
          danger: Tone(
            Color(0xffB91C1C),
            Color(0xffFFFFFF),
            Color(0xffFEE2E2),
            Color(0xff991B1B),
          ),
          info: Tone(
            Color(0xff1D4ED8),
            Color(0xffFFFFFF),
            Color(0xffDBEAFE),
            Color(0xff1E40AF),
          ),
        );
  final colors =
      ColorScheme.fromSeed(
        seedColor: const Color(0xffF47C2C),
        brightness: brightness,
      ).copyWith(
        primary: dark ? const Color(0xffF47C2C) : const Color(0xffA84A12),
        onPrimary: dark ? const Color(0xff12100F) : const Color(0xffFFFFFF),
        primaryContainer: dark
            ? const Color(0xff50220B)
            : const Color(0xffFFE0C8),
        onPrimaryContainer: dark
            ? const Color(0xffFFCA9F)
            : const Color(0xff7B350E),
        secondary: dark ? const Color(0xffC9BDB5) : const Color(0xff5B4E46),
        onSecondary: dark ? const Color(0xff12100F) : const Color(0xffFFFFFF),
        surface: dark ? const Color(0xff12100F) : const Color(0xffFAF7F4),
        surfaceContainer: dark
            ? const Color(0xff1B1715)
            : const Color(0xffF3EEE9),
        surfaceContainerHigh: dark
            ? const Color(0xff27211E)
            : const Color(0xffE5DCD5),
        surfaceContainerHighest: dark
            ? const Color(0xff3A312D)
            : const Color(0xffC9BDB5),
        onSurface: dark ? const Color(0xffF3EEE9) : const Color(0xff3A312D),
        onSurfaceVariant: dark
            ? const Color(0xffC9BDB5)
            : const Color(0xff5B4E46),
        outline: dark ? const Color(0xff807168) : const Color(0xff807168),
        outlineVariant: dark
            ? const Color(0xff3A312D)
            : const Color(0xffC9BDB5),
        error: feedback.danger.color,
        onError: feedback.danger.onColor,
        errorContainer: feedback.danger.container,
        onErrorContainer: feedback.danger.onContainer,
      );
  final shape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(AppRadius.control),
  );
  final base = ButtonStyle(
    minimumSize: const WidgetStatePropertyAll(
      Size(AppSize.touch, AppSize.touch),
    ),
    shape: WidgetStatePropertyAll(shape),
    padding: const WidgetStatePropertyAll(
      EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    ),
    side: WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.focused)
          ? BorderSide(color: colors.onSurface, width: 2)
          : null,
    ),
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: colors,
    scaffoldBackgroundColor: colors.surface,
    extensions: [feedback],
    fontFamily: 'Inter',
    textTheme: _type.apply(
      bodyColor: colors.onSurface,
      displayColor: colors.onSurface,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: base.merge(
        FilledButton.styleFrom(
          disabledBackgroundColor: colors.surfaceContainerHigh,
          disabledForegroundColor: colors.onSurfaceVariant,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: base.copyWith(
        foregroundColor: WidgetStatePropertyAll(colors.onSurface),
        side: WidgetStateProperty.resolveWith(
          (states) => BorderSide(
            color: states.contains(WidgetState.focused)
                ? colors.primary
                : colors.outline,
            width: states.contains(WidgetState.focused) ? 2 : 1,
          ),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(style: base),
    iconButtonTheme: IconButtonThemeData(
      style: base.copyWith(
        padding: const WidgetStatePropertyAll(EdgeInsets.zero),
      ),
    ),
    chipTheme: ChipThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.chip),
      ),
      selectedColor: colors.primaryContainer,
    ),
    dialogTheme: DialogThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.dialog),
      ),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      linearMinHeight: AppSize.progress,
      borderRadius: BorderRadius.circular(8),
      linearTrackColor: colors.surfaceContainerHighest,
    ),
  );
}
