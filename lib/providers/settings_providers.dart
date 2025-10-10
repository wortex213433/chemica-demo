import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  Locale _locale = const Locale('en');
  String _themeName = 'classic';

  ThemeMode get themeMode => _themeMode;
  Locale get locale => _locale;
  String get themeName => _themeName;

  SettingsProvider() {
    _loadPrefs();
  }

  Future _loadPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    _themeName = prefs.getString('themeName') ?? 'classic';
    String? lang = prefs.getString('lang');
    if (lang != null) _locale = Locale(lang);
    String? tm = prefs.getString('themeMode');
    if (tm == 'light') _themeMode = ThemeMode.light;
    if (tm == 'dark') _themeMode = ThemeMode.dark;
    if (tm == 'system') _themeMode = ThemeMode.system;
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('themeMode', mode.name);
    notifyListeners();
  }

  void setLocale(Locale locale) async {
    _locale = locale;
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('lang', locale.languageCode);
    notifyListeners();
  }

  void setThemeName(String theme) async {
    _themeName = theme;
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('themeName', theme);
    notifyListeners();
  }
}
