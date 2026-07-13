part of 'theme_and_local_cubit.dart';

class ThemeAndLocalState {
  final bool isDark;
  final String locale;
  final String theme;
  final double textScaleFactor;

  const ThemeAndLocalState({
    this.isDark = false,
    this.locale = 'en',
    this.theme = 'blue',
    this.textScaleFactor = 1.0,
  });

  ThemeAndLocalState copyWith({
    bool? isDark,
    String? locale,
    String? theme,
    double? textScaleFactor,
  }) {
    return ThemeAndLocalState(
      isDark: isDark ?? this.isDark,
      locale: locale ?? this.locale,
      theme: theme ?? this.theme,
      textScaleFactor: textScaleFactor ?? this.textScaleFactor,
    );
  }
}