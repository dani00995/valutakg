import 'package:flutter_bloc/flutter_bloc.dart';

enum AppLanguage {
  ru('ru', 'Русский'),
  en('en', 'English'),
  ky('ky', 'Кыргызча');

  const AppLanguage(this.code, this.nativeName);

  final String code;
  final String nativeName;
}

class LanguageCubit extends Cubit<AppLanguage> {
  LanguageCubit() : super(AppLanguage.ru);

  void setLanguage(AppLanguage language) {
    emit(language);
  }
}
