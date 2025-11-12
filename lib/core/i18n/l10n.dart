import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart';

class L10n {
  static const supportedLocales = [
    Locale('en'), // English
    Locale('id'), // Indonesian
  ];

  static const localizationsDelegates = [
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];

  static String get currentLanguageCode => Intl.getCurrentLocale();

  /// Contoh helper untuk ganti bahasa runtime
  static void changeLocale(BuildContext context, Locale locale) {
    Locale newLocale = supportedLocales.contains(locale)
        ? locale
        : const Locale('en');
    LocaleSettings.updateLocale(newLocale);
  }
}

class LocaleSettings {
  static final ValueNotifier<Locale> currentLocale =
      ValueNotifier(const Locale('id'));

  static void updateLocale(Locale locale) {
    currentLocale.value = locale;
  }
}
