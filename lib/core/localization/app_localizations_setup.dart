import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'app_localizations_delegate.dart';

class AppLocalizationsSetup {
  static final Iterable<Locale> supportedLocales = const [
    Locale('en'),
    Locale('ro'),
    Locale('ru'),
  ];

  static final Iterable<LocalizationsDelegate<dynamic>> supportedDelegates = const [
    AppLocalizationsDelegate(),
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];
}
