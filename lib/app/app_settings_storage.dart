import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:valutakg/app/language_cubit.dart';

class AppSettingsStorage {
  const AppSettingsStorage(this._preferences);

  static const _themeModeKey = 'app_theme_mode';
  static const _languageKey = 'app_language';

  final SharedPreferences _preferences;

  ThemeMode readThemeMode() {
    final value = _preferences.getString(_themeModeKey);

    return ThemeMode.values.firstWhere(
      (themeMode) => themeMode.name == value,
      orElse: () => ThemeMode.system,
    );
  }

  Future<void> saveThemeMode(ThemeMode themeMode) {
    return _preferences.setString(_themeModeKey, themeMode.name);
  }

  AppLanguage readLanguage() {
    final value = _preferences.getString(_languageKey);

    return AppLanguage.values.firstWhere(
      (language) => language.code == value,
      orElse: () => AppLanguage.ru,
    );
  }

  Future<void> saveLanguage(AppLanguage language) {
    return _preferences.setString(_languageKey, language.code);
  }
}
