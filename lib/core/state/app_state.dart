import 'package:flutter/material.dart';

/// Estado global simple de TokTik (sin paquetes extra de estado)
/// para concentrar la clase en Tema, Diseño Adaptable y Navegación.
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

/// InheritedNotifier para leer AppState desde cualquier pantalla de TokTik.
class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState appState,
    required super.child,
  }) : super(notifier: appState);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'No se encontró AppStateScope en el árbol de widgets.');
    return scope!.notifier!;
  }
}
