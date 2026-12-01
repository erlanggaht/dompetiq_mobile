import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleStore extends ChangeNotifier {
  static const _key = 'locale';
  static LocaleStore? active;
  Locale _locale = const Locale('en');

  Locale get locale => _locale;

  Future<void> load() async {
    final value = (await SharedPreferences.getInstance()).getString(_key);
    _locale = switch (value) {
      'id' => const Locale('id'),
      'en' => const Locale('en'),
      _ => const Locale('en'),
    };
  }

  Future<void> setLocale(Locale locale) async {
    _locale = locale;
    notifyListeners();
    await (await SharedPreferences.getInstance()).setString(
      _key,
      locale.languageCode,
    );
  }
}
