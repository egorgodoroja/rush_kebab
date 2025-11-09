import "dart:convert";

import "package:flutter/material.dart";
import "package:flutter/services.dart";

class AppLocalizations{
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context){
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  Map<String, dynamic>? _translations;

  Future<void> load() async {
    String path = "assets/localizations/${locale.languageCode}.json";
    String loads = await rootBundle.loadString(path);
    Map<String, dynamic> json = jsonDecode(loads);
    _translations = json;
  }

  String translate(String key){
    return _translations?[key] ?? key;
  }
}