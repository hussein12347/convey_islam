import 'package:bloc/bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'theme_and_local_state.dart';

class ThemeAndLocalCubit extends Cubit<ThemeAndLocalState> {
  ThemeAndLocalCubit() : super(const ThemeAndLocalState());

  Future<void> loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool('isDark') ?? true;
    final locale = prefs.getString('locale') ?? 'en';
    final theme = prefs.getString('theme') ?? 'blue';
    final textScaleFactor = prefs.getDouble('textScaleFactor') ?? 1.0; // 👈 تحميل حجم الخط

    emit(ThemeAndLocalState(
      isDark: isDark,
      locale: locale,
      theme: theme,
      textScaleFactor: textScaleFactor,
    ));
  }

  Future<void> toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final newTheme = !state.isDark;
    await prefs.setBool('isDark', newTheme);
    emit(state.copyWith(isDark: newTheme));
  }

  Future<void> changeLanguage(String langCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('locale', langCode);
    emit(state.copyWith(locale: langCode));
  }

  Future<void> changeTheme(String theme) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme', theme);
    emit(state.copyWith(theme: theme));
  }

  // 👈 الدالة الجديدة لتغيير حجم الخط
  Future<void> changeTextScale(double scale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('textScaleFactor', scale);
    emit(state.copyWith(textScaleFactor: scale));
  }
}