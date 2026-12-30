import 'package:material_ui/material_ui.dart';

/// Material 3 theme configuration for SupplyShare.
class AppTheme {
  const AppTheme._();

  static const Color _seedColor = Color(0xFF1B5E20);

  /// Light theme used by default.
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seedColor,
          brightness: Brightness.light,
        ),
      );

  /// Dark theme for system dark mode.
  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seedColor,
          brightness: Brightness.dark,
        ),
      );
}
