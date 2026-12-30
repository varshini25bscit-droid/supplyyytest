import 'package:material_ui/material_ui.dart';
import 'package:supplyshare/themes/app_colors.dart';
import 'package:supplyshare/themes/app_typography.dart';

/// Material 3 disaster-relief theme configuration for SupplyShare.
class AppTheme {
  const AppTheme._();

  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.rescueOrange,
      brightness: Brightness.light,
    ).copyWith(
      primary: AppColors.rescueOrangeDeep,
      onPrimary: Colors.white,
      primaryContainer: const Color(0xFFFFEDD5),
      onPrimaryContainer: AppColors.slate950,
      secondary: AppColors.reliefTeal,
      onSecondary: Colors.white,
      secondaryContainer: const Color(0xFFCCFBF1),
      onSecondaryContainer: const Color(0xFF134E4A),
      error: AppColors.alertCrimson,
      surface: AppColors.slate50,
      onSurface: AppColors.slate950,
      onSurfaceVariant: AppColors.slate500,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.slate50,
      textTheme: AppTypography.buildTextTheme(colorScheme),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.slate950,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: AppColors.slate200),
        ),
      ),
    );
  }

  static ThemeData get dark {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.rescueOrange,
      brightness: Brightness.dark,
    ).copyWith(
      primary: AppColors.rescueOrange,
      onPrimary: Colors.white,
      secondary: AppColors.reliefTealBright,
      onSecondary: AppColors.slate950,
      error: AppColors.alertCrimson,
      surface: AppColors.slate950,
      onSurface: AppColors.slate50,
      onSurfaceVariant: const Color(0xFF94A3B8),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.slate950,
      textTheme: AppTypography.buildTextTheme(colorScheme),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.slate950,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: AppColors.slate900,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: AppColors.slate800),
        ),
      ),
    );
  }
}
