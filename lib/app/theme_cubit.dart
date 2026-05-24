import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:valutakg/app/app_settings_storage.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(this._storage) : super(_storage.readThemeMode());

  final AppSettingsStorage _storage;

  Future<void> setThemeMode(ThemeMode themeMode) async {
    if (state == themeMode) {
      return;
    }

    emit(themeMode);
    await _storage.saveThemeMode(themeMode);
  }

  Future<void> toggleTheme(Brightness currentBrightness) {
    final isDark =
        state == ThemeMode.dark ||
        state == ThemeMode.system && currentBrightness == Brightness.dark;
    return setThemeMode(isDark ? ThemeMode.light : ThemeMode.dark);
  }
}
