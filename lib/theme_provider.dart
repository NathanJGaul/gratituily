import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _themeName = Expando<String>('themeName');

/// An extension that adds a `name` property to `ThemeData`, which stores the
/// name of the theme.
///
/// This is used to identify the theme in the UI.
extension NamedThemeData on ThemeData {
  String get name => _themeName[this] ?? '';
  set name(String value) => _themeName[this] = value;
}

class AppThemes {
  static final ThemeData monochrome = ThemeData(
    brightness: Brightness.light,
    primaryColor: Colors.grey[800],
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.grey[800]),
      titleTextStyle: TextStyle(
        color: Colors.grey[800],
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: Colors.grey[800], fontSize: 18),
      bodyMedium: TextStyle(color: Colors.grey[800]),
    ),
    colorScheme: ColorScheme.fromSwatch().copyWith(
      secondary: Colors.grey[600],
      brightness: Brightness.light,
    ),
  )..name = 'Monochrome';

  static final ThemeData ocean = ThemeData(
    brightness: Brightness.light,
    primaryColor: const Color(0xFF0077B6),
    scaffoldBackgroundColor: const Color(0xFFF0F8FF),
    appBarTheme: AppBarTheme(
      backgroundColor: const Color(0xFFF0F8FF),
      elevation: 0,
      iconTheme: const IconThemeData(color: Color(0xFF0077B6)),
      titleTextStyle: const TextStyle(
        color: Color(0xFF0077B6),
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFF023E8A), fontSize: 18),
      bodyMedium: TextStyle(color: Color(0xFF023E8A)),
    ),
    colorScheme: ColorScheme.fromSwatch().copyWith(
      secondary: const Color(0xFF00B4D8),
      brightness: Brightness.light,
    ),
  )..name = 'Ocean';

  static final ThemeData sunset = ThemeData(
    brightness: Brightness.dark,
    primaryColor: const Color(0xFFF9A825),
    scaffoldBackgroundColor: const Color(0xFF212121),
    appBarTheme: AppBarTheme(
      backgroundColor: const Color(0xFF212121),
      elevation: 0,
      iconTheme: const IconThemeData(color: Color(0xFFFBC02D)),
      titleTextStyle: const TextStyle(
        color: Color(0xFFFBC02D),
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFFFFFDE7), fontSize: 18),
      bodyMedium: TextStyle(color: Color(0xFFFFFDE7)),
    ),
    colorScheme: ColorScheme.fromSwatch().copyWith(
      secondary: const Color(0xFFFF8F00),
      brightness: Brightness.dark,
    ),
  )..name = 'Sunset';

  static final ThemeData forest = ThemeData(
    brightness: Brightness.light,
    primaryColor: const Color(0xFF2E7D32),
    scaffoldBackgroundColor: const Color(0xFFF1F8E9),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFF1F8E9),
      elevation: 0,
      iconTheme: IconThemeData(color: Color(0xFF2E7D32)),
      titleTextStyle: TextStyle(
        color: Color(0xFF1B5E20),
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFF1B5E20), fontSize: 18),
      bodyMedium: TextStyle(color: Color(0xFF1B5E20)),
    ),
    colorScheme: ColorScheme.fromSwatch().copyWith(
      secondary: const Color(0xFF66BB6A),
      brightness: Brightness.light,
    ),
  )..name = 'Forest';

  static final ThemeData lavender = ThemeData(
    brightness: Brightness.light,
    primaryColor: const Color(0xFF7E57C2),
    scaffoldBackgroundColor: const Color(0xFFF3E5F5),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFF3E5F5),
      elevation: 0,
      iconTheme: IconThemeData(color: Color(0xFF7E57C2)),
      titleTextStyle: TextStyle(
        color: Color(0xFF512DA8),
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFF4527A0), fontSize: 18),
      bodyMedium: TextStyle(color: Color(0xFF4527A0)),
    ),
    colorScheme: ColorScheme.fromSwatch().copyWith(
      secondary: const Color(0xFFB39DDB),
      brightness: Brightness.light,
    ),
  )..name = 'Lavender';

  static final ThemeData berry = ThemeData(
    brightness: Brightness.light,
    primaryColor: const Color(0xFFC2185B),
    scaffoldBackgroundColor: const Color(0xFFFFEBEE),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFFFEBEE),
      elevation: 0,
      iconTheme: IconThemeData(color: Color(0xFFC2185B)),
      titleTextStyle: TextStyle(
        color: Color(0xFFAD1457),
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFF880E4F), fontSize: 18),
      bodyMedium: TextStyle(color: Color(0xFF880E4F)),
    ),
    colorScheme: ColorScheme.fromSwatch().copyWith(
      secondary: const Color(0xFFF06292),
      brightness: Brightness.light,
    ),
  )..name = 'Berry';

  static final ThemeData midnight = ThemeData(
    brightness: Brightness.dark,
    primaryColor: const Color(0xFF0D47A1),
    scaffoldBackgroundColor: const Color(0xFF0A0E1A),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF0A0E1A),
      elevation: 0,
      iconTheme: IconThemeData(color: Color(0xFF42A5F5)),
      titleTextStyle: TextStyle(
        color: Color(0xFF90CAF9),
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFFE3F2FD), fontSize: 18),
      bodyMedium: TextStyle(color: Color(0xFFE3F2FD)),
    ),
    colorScheme: ColorScheme.fromSwatch().copyWith(
      secondary: const Color(0xFF1565C0),
      brightness: Brightness.dark,
    ),
  )..name = 'Midnight';

  static final ThemeData solarizedLight = ThemeData(
    brightness: Brightness.light,
    primaryColor: const Color(0xFF268BD2),
    scaffoldBackgroundColor: const Color(0xFFFDF6E3),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFFDF6E3),
      elevation: 0,
      iconTheme: IconThemeData(color: Color(0xFF268BD2)),
      titleTextStyle: TextStyle(
        color: Color(0xFF657B83),
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFF586E75), fontSize: 18),
      bodyMedium: TextStyle(color: Color(0xFF586E75)),
    ),
    colorScheme: ColorScheme.fromSwatch().copyWith(
      secondary: const Color(0xFF2AA198),
      brightness: Brightness.light,
    ),
  )..name = 'Solarized Light';

  static final ThemeData solarizedDark = ThemeData(
    brightness: Brightness.dark,
    primaryColor: const Color(0xFF268BD2),
    scaffoldBackgroundColor: const Color(0xFF002B36),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF002B36),
      elevation: 0,
      iconTheme: IconThemeData(color: Color(0xFFB58900)),
      titleTextStyle: TextStyle(
        color: Color(0xFF93A1A1),
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFFEEE8D5), fontSize: 18),
      bodyMedium: TextStyle(color: Color(0xFFEEE8D5)),
    ),
    colorScheme: ColorScheme.fromSwatch().copyWith(
      secondary: const Color(0xFF2AA198),
      brightness: Brightness.dark,
    ),
  )..name = 'Solarized Dark';

  static final ThemeData rose = ThemeData(
    brightness: Brightness.light,
    primaryColor: const Color(0xFFD81B60),
    scaffoldBackgroundColor: const Color(0xFFFFF1F3),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFFFF1F3),
      elevation: 0,
      iconTheme: IconThemeData(color: Color(0xFFD81B60)),
      titleTextStyle: TextStyle(
        color: Color(0xFFC2185B),
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFFAD1457), fontSize: 18),
      bodyMedium: TextStyle(color: Color(0xFFAD1457)),
    ),
    colorScheme: ColorScheme.fromSwatch().copyWith(
      secondary: const Color(0xFFF48FB1),
      brightness: Brightness.light,
    ),
  )..name = 'Rose';

  static final ThemeData mint = ThemeData(
    brightness: Brightness.light,
    primaryColor: const Color(0xFF26A69A),
    scaffoldBackgroundColor: const Color(0xFFE0F2F1),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFE0F2F1),
      elevation: 0,
      iconTheme: IconThemeData(color: Color(0xFF26A69A)),
      titleTextStyle: TextStyle(
        color: Color(0xFF00796B),
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFF004D40), fontSize: 18),
      bodyMedium: TextStyle(color: Color(0xFF004D40)),
    ),
    colorScheme: ColorScheme.fromSwatch().copyWith(
      secondary: const Color(0xFF80CBC4),
      brightness: Brightness.light,
    ),
  )..name = 'Mint';

  static final ThemeData amber = ThemeData(
    brightness: Brightness.light,
    primaryColor: const Color(0xFFFF8F00),
    scaffoldBackgroundColor: const Color(0xFFFFF8E1),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFFFF8E1),
      elevation: 0,
      iconTheme: IconThemeData(color: Color(0xFFFF8F00)),
      titleTextStyle: TextStyle(
        color: Color(0xFFEF6C00),
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFF5D4037), fontSize: 18),
      bodyMedium: TextStyle(color: Color(0xFF5D4037)),
    ),
    colorScheme: ColorScheme.fromSwatch().copyWith(
      secondary: const Color(0xFFFFC107),
      brightness: Brightness.light,
    ),
  )..name = 'Amber';

  static final ThemeData plum = ThemeData(
    brightness: Brightness.dark,
    primaryColor: const Color(0xFF6A1B9A),
    scaffoldBackgroundColor: const Color(0xFF1E0E2F),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1E0E2F),
      elevation: 0,
      iconTheme: IconThemeData(color: Color(0xFFAB47BC)),
      titleTextStyle: TextStyle(
        color: Color(0xFFE1BEE7),
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFFF3E5F5), fontSize: 18),
      bodyMedium: TextStyle(color: Color(0xFFF3E5F5)),
    ),
    colorScheme: ColorScheme.fromSwatch().copyWith(
      secondary: const Color(0xFF8E24AA),
      brightness: Brightness.dark,
    ),
  )..name = 'Plum';

  static final themes = [
    monochrome,
    ocean,
    sunset,
    forest,
    lavender,
    berry,
    midnight,
    solarizedLight,
    solarizedDark,
    rose,
    mint,
    amber,
    plum,
  ];
}

class ThemeProvider with ChangeNotifier {
  static const _themePrefKey = 'themeKey';
  final SharedPreferences _prefs;

  ThemeData _currentTheme;

  ThemeProvider(this._prefs)
    : _currentTheme = _themeFromKey(_prefs.getString(_themePrefKey));

  static ThemeData _themeFromKey(String? key) {
    return AppThemes.themes.firstWhere(
      (t) => t.name == key,
      orElse: () => AppThemes.monochrome,
    );
  }

  ThemeData get currentTheme => _currentTheme;

  Future<void> setTheme(ThemeData theme) async {
    if (_currentTheme == theme) return;
    await _prefs.setString(_themePrefKey, theme.name);
    _currentTheme = theme;
    notifyListeners();
  }
}
