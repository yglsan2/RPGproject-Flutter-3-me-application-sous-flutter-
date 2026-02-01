import 'package:flutter/material.dart';
import 'strings_fr.dart';

/// PNJDR : français uniquement (INS/MV v3).
abstract class AppTranslations {
  static const List<Locale> supportedLocales = [Locale('fr')];

  static Map<String, String> stringsFor(Locale locale) {
    return stringsFr;
  }
}
