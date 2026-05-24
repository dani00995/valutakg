import 'package:flutter/material.dart';
import 'package:valutakg/app/language_cubit.dart';

class AppLocalizations {
  const AppLocalizations(this.currentLanguage);

  final AppLanguage currentLanguage;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const supportedLocales = [Locale('ru'), Locale('en'), Locale('ky')];

  static const delegate = _AppLocalizationsDelegate();

  String get appTitle => _text('appTitle');
  String get home => _text('home');
  String get credits => _text('credits');
  String get statistics => _text('statistics');
  String get settings => _text('settings');
  String get exchangeRates => _text('exchangeRates');
  String get average => _text('average');
  String get best => _text('best');
  String get buy => _text('buy');
  String get sell => _text('sell');
  String get updated => _text('updated');
  String get loadingRates => _text('loadingRates');
  String get loadingChart => _text('loadingChart');
  String get loadingCreditOffers => _text('loadingCreditOffers');
  String get loadingOrganizationRates => _text('loadingOrganizationRates');
  String get loadingCalculatorData => _text('loadingCalculatorData');
  String get chartDataUnavailable => _text('chartDataUnavailable');
  String get rateTrend => _text('rateTrend');
  String get bankRates => _text('bankRates');
  String get updateTimeUnavailable => _text('updateTimeUnavailable');
  String get creditOffers => _text('creditOffers');
  String get offers => _text('offers');
  String get rate => _text('rate');
  String get term => _text('term');
  String get rateOnRequest => _text('rateOnRequest');
  String get flexibleTerm => _text('flexibleTerm');
  String get islamicFinance => _text('islamicFinance');
  String get bankCreditProduct => _text('bankCreditProduct');
  String get fromRate => _text('fromRate');
  String get upToMonths => _text('upToMonths');
  String get portfolio => _text('portfolio');
  String get recentlyRisen => _text('recentlyRisen');
  String get marketWatch => _text('marketWatch');
  String get calculator => _text('calculator');
  String get calculatorDescription => _text('calculatorDescription');
  String get amount => _text('amount');
  String get from => _text('from');
  String get to => _text('to');
  String get swapCurrencies => _text('swapCurrencies');
  String get result => _text('result');
  String get language => _text('language');
  String get theme => _text('theme');
  String get systemTheme => _text('systemTheme');
  String get lightTheme => _text('lightTheme');
  String get darkTheme => _text('darkTheme');
  String get appearance => _text('appearance');

  String countOffers(int count) {
    return _text('countOffers').replaceAll('{count}', count.toString());
  }

  String updatedAt(String time) {
    return '$updated $time';
  }

  String trendFor(String code) {
    return '$code $rateTrend';
  }

  String fromRateValue(String value) {
    return fromRate.replaceAll('{value}', value);
  }

  String upToMonthsValue(int months) {
    return upToMonths.replaceAll('{months}', months.toString());
  }

  String _text(String key) {
    return _localizedValues[currentLanguage.code]![key] ??
        _localizedValues['ru']![key]!;
  }
}

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return AppLanguage.values.any(
      (language) => language.code == locale.languageCode,
    );
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    final language = AppLanguage.values.firstWhere(
      (language) => language.code == locale.languageCode,
      orElse: () => AppLanguage.ru,
    );
    return AppLocalizations(language);
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) {
    return false;
  }
}

const _localizedValues = {
  'ru': {
    'appTitle': 'Kursom',
    'home': 'Главная',
    'credits': 'Кредиты',
    'statistics': 'Калькулятор',
    'settings': 'Настройки',
    'exchangeRates': 'Курсы валют',
    'average': 'Средний',
    'best': 'Лучший',
    'buy': 'Покупка',
    'sell': 'Продажа',
    'updated': 'Обновлено',
    'loadingRates': 'Загрузка курсов валют...',
    'loadingChart': 'Загрузка графика...',
    'loadingCreditOffers': 'Загрузка кредитов...',
    'loadingOrganizationRates': 'Загрузка курсов банков...',
    'loadingCalculatorData': 'Загрузка данных калькулятора...',
    'chartDataUnavailable': 'Данных для графика пока нет',
    'rateTrend': 'график',
    'bankRates': 'Курсы по банкам',
    'updateTimeUnavailable': 'Время обновления недоступно',
    'creditOffers': 'Кредитные предложения',
    'offers': 'предложений',
    'countOffers': '{count} предложений',
    'rate': 'Ставка',
    'term': 'Срок',
    'rateOnRequest': 'Ставка по запросу',
    'flexibleTerm': 'Гибкий срок',
    'islamicFinance': 'Исламское финансирование',
    'bankCreditProduct': 'Банковский кредит',
    'fromRate': 'от {value}%',
    'upToMonths': 'до {months} мес.',
    'portfolio': 'Портфель',
    'recentlyRisen': 'Недавно выросли',
    'marketWatch': 'Рынок',
    'calculator': 'Калькулятор',
    'calculatorDescription': 'Расчет по полученным курсам',
    'amount': 'Сумма',
    'from': 'Из',
    'to': 'В',
    'swapCurrencies': 'Поменять валюты',
    'result': 'Результат',
    'language': 'Язык',
    'theme': 'Тема',
    'systemTheme': 'Как в устройстве',
    'lightTheme': 'Светлая',
    'darkTheme': 'Темная',
    'appearance': 'Оформление',
  },
  'en': {
    'appTitle': 'Kursom',
    'home': 'Home',
    'credits': 'Credits',
    'statistics': 'Calculator',
    'settings': 'Settings',
    'exchangeRates': 'Exchange rates',
    'average': 'Average',
    'best': 'Best',
    'buy': 'Buy',
    'sell': 'Sell',
    'updated': 'Updated',
    'loadingRates': 'Loading exchange rates...',
    'loadingChart': 'Loading chart...',
    'loadingCreditOffers': 'Loading credit offers...',
    'loadingOrganizationRates': 'Loading bank rates...',
    'loadingCalculatorData': 'Loading calculator data...',
    'chartDataUnavailable': 'Chart data is not available yet',
    'rateTrend': 'trend',
    'bankRates': 'Bank rates',
    'updateTimeUnavailable': 'Update time unavailable',
    'creditOffers': 'Credit offers',
    'offers': 'offers',
    'countOffers': '{count} offers',
    'rate': 'Rate',
    'term': 'Term',
    'rateOnRequest': 'Rate on request',
    'flexibleTerm': 'Flexible term',
    'islamicFinance': 'Islamic finance',
    'bankCreditProduct': 'Bank credit product',
    'fromRate': 'from {value}%',
    'upToMonths': 'up to {months} mo.',
    'portfolio': 'Portfolio',
    'recentlyRisen': 'Recently Risen',
    'marketWatch': 'Market Watch',
    'calculator': 'Calculator',
    'calculatorDescription': 'Calculated from loaded rates',
    'amount': 'Amount',
    'from': 'From',
    'to': 'To',
    'swapCurrencies': 'Swap currencies',
    'result': 'Result',
    'language': 'Language',
    'theme': 'Theme',
    'systemTheme': 'Use device setting',
    'lightTheme': 'Light',
    'darkTheme': 'Dark',
    'appearance': 'Appearance',
  },
  'ky': {
    'appTitle': 'Kursom',
    'home': 'Башкы бет',
    'credits': 'Кредиттер',
    'statistics': 'Калькулятор',
    'settings': 'Жөндөөлөр',
    'exchangeRates': 'Валюта курстары',
    'average': 'Орточо',
    'best': 'Эң жакшы',
    'buy': 'Сатып алуу',
    'sell': 'Сатуу',
    'updated': 'Жаңыртылды',
    'loadingRates': 'Валюта курстары жүктөлүүдө...',
    'loadingChart': 'График жүктөлүүдө...',
    'loadingCreditOffers': 'Кредиттер жүктөлүүдө...',
    'loadingOrganizationRates': 'Банктардын курстары жүктөлүүдө...',
    'loadingCalculatorData': 'Калькулятор маалыматтары жүктөлүүдө...',
    'chartDataUnavailable': 'График үчүн маалымат азырынча жок',
    'rateTrend': 'графиги',
    'bankRates': 'Банктар боюнча курстар',
    'updateTimeUnavailable': 'Жаңыртуу убактысы жок',
    'creditOffers': 'Кредиттик сунуштар',
    'offers': 'сунуш',
    'countOffers': '{count} сунуш',
    'rate': 'Чен',
    'term': 'Мөөнөт',
    'rateOnRequest': 'Чен суроо боюнча',
    'flexibleTerm': 'Ийкемдүү мөөнөт',
    'islamicFinance': 'Ислам каржылоосу',
    'bankCreditProduct': 'Банк кредити',
    'fromRate': '{value}% дан',
    'upToMonths': '{months} айга чейин',
    'portfolio': 'Портфель',
    'recentlyRisen': 'Жакында өскөндөр',
    'marketWatch': 'Рынок',
    'calculator': 'Калькулятор',
    'calculatorDescription': 'Жүктөлгөн курстар боюнча эсептөө',
    'amount': 'Сумма',
    'from': 'Кайсыдан',
    'to': 'Кайсыга',
    'swapCurrencies': 'Валюталарды алмаштыруу',
    'result': 'Натыйжа',
    'language': 'Тил',
    'theme': 'Тема',
    'systemTheme': 'Түзмөктөгүдөй',
    'lightTheme': 'Жарык',
    'darkTheme': 'Караңгы',
    'appearance': 'Көрүнүш',
  },
};
