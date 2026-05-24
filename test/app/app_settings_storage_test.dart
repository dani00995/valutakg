import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:valutakg/app/app_settings_storage.dart';
import 'package:valutakg/app/language_cubit.dart';
import 'package:valutakg/app/theme_cubit.dart';

void main() {
  test('uses system theme until user selects a theme', () async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final storage = AppSettingsStorage(preferences);

    final themeCubit = ThemeCubit(storage);

    expect(themeCubit.state, ThemeMode.system);
  });

  test('persists selected theme and language', () async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final storage = AppSettingsStorage(preferences);

    await ThemeCubit(storage).setThemeMode(ThemeMode.dark);
    await LanguageCubit(storage).setLanguage(AppLanguage.en);

    expect(ThemeCubit(storage).state, ThemeMode.dark);
    expect(LanguageCubit(storage).state, AppLanguage.en);
  });
}
