import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:valutakg/app/app_settings_storage.dart';

enum AppLanguage {
  ru('ru', 'Русский'),
  en('en', 'English'),
  ky('ky', 'Кыргызча');

  const AppLanguage(this.code, this.nativeName);

  final String code;
  final String nativeName;
}

class LanguageCubit extends Cubit<AppLanguage> {
  LanguageCubit(this._storage) : super(_storage.readLanguage());

  final AppSettingsStorage _storage;

  Future<void> setLanguage(AppLanguage language) async {
    if (state == language) {
      return;
    }

    emit(language);
    await _storage.saveLanguage(language);
  }
}
