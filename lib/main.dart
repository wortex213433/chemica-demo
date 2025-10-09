import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/home_screen.dart';
import 'themes/app_themes.dart';
import 'l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const ChemicaRoot());
}

class ChemicaRoot extends StatefulWidget {
  const ChemicaRoot({super.key});
  @override
  State<ChemicaRoot> createState() => _ChemicaRootState();
}

class _ChemicaRootState extends State<ChemicaRoot> {
  ThemeMode _themeMode = ThemeMode.system;
  Locale _locale = const Locale('en');

  void setThemeMode(ThemeMode mode) {
    setState(() => _themeMode = mode);
  }

  void setLocale(Locale locale) {
    setState(() => _locale = locale);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chemica',
      theme: AppThemes.lightTheme,
      darkTheme: AppThemes.darkTheme,
      themeMode: _themeMode,
      locale: _locale,
      supportedLocales: const [
        Locale('en'),
        Locale('tr'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: HomeScreen(
        onThemeChanged: setThemeMode,
        onLocaleChanged: setLocale,
        themeMode: _themeMode,
        locale: _locale,
      ),
    );
  }
}
