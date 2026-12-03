import 'package:flutter/material.dart';

/// Estado global de TokTik usando ChangeNotifier + paquete `provider`.
///
/// Reglas clave para enseñar en clase:
/// - `context.watch<AppState>()` -> lee y REDIBUJA cuando se llama `notifyListeners()`.
/// - `context.read<AppState>()`  -> ejecuta acciones (dentro de `onPressed`) sin redibujar.
class AppState extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark;
  Color _seedColor = const Color(0xFFE50914); // Rojo cine
  bool _isLoggedIn = true;
  bool _showScreenInspector = true;
  final Set<String> _likedMovieIds = {'interstellar', 'spider-verse'};
  final Set<String> _savedMovieIds = {'dune-2'};
  final Map<String, int> _userRatings = {};

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  Color get seedColor => _seedColor;
  bool get isLoggedIn => _isLoggedIn;
  bool get showScreenInspector => _showScreenInspector;

  Set<String> get likedMovieIds => Set.unmodifiable(_likedMovieIds);
  Set<String> get savedMovieIds => Set.unmodifiable(_savedMovieIds);
  Map<String, int> get userRatings => Map.unmodifiable(_userRatings);
  int get totalLikes => _likedMovieIds.length;

  void toggleThemeMode() {
    _themeMode =
        _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  void setDarkMode(bool isDark) {
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void setSeedColor(Color color) {
    _seedColor = color;
    notifyListeners();
  }

  void setLoggedIn(bool value) {
    if (_isLoggedIn == value) return;
    _isLoggedIn = value;
    notifyListeners();
  }

  void toggleScreenInspector() {
    _showScreenInspector = !_showScreenInspector;
    notifyListeners();
  }

  bool isLiked(String movieId) => _likedMovieIds.contains(movieId);

  void toggleLike(String movieId) {
    if (_likedMovieIds.contains(movieId)) {
      _likedMovieIds.remove(movieId);
    } else {
      _likedMovieIds.add(movieId);
    }
    notifyListeners();
  }

  bool isSaved(String movieId) => _savedMovieIds.contains(movieId);

  void toggleSaved(String movieId) {
    if (_savedMovieIds.contains(movieId)) {
      _savedMovieIds.remove(movieId);
    } else {
      _savedMovieIds.add(movieId);
    }
    notifyListeners();
  }

  int? ratingFor(String movieId) => _userRatings[movieId];

  void setRating(String movieId, int stars) {
    _userRatings[movieId] = stars;
    notifyListeners();
  }
}
