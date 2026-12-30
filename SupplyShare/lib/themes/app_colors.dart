import 'package:material_ui/material_ui.dart';

/// Disaster-relief themed color palette and gradients for SupplyShare.
class AppColors {
  const AppColors._();

  // Brand & Emergency Accents
  static const Color rescueOrange = Color(0xFFF97316);
  static const Color rescueOrangeDeep = Color(0xFFEA580C);
  static const Color reliefTeal = Color(0xFF0D9488);
  static const Color reliefTealBright = Color(0xFF14B8A6);
  static const Color alertCrimson = Color(0xFFDC2626);
  static const Color cautionAmber = Color(0xFFF59E0B);

  // Neutral Surfaces (Daylight & Field Dark)
  static const Color slate950 = Color(0xFF0F172A);
  static const Color slate900 = Color(0xFF1E293B);
  static const Color slate800 = Color(0xFF334155);
  static const Color slate500 = Color(0xFF64748B);
  static const Color slate200 = Color(0xFFE2E8F0);
  static const Color slate50 = Color(0xFFF8FAFC);

  // Curated Gradients
  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      slate950,
      Color(0xFF134E4A),
      rescueOrangeDeep,
    ],
    stops: [0.0, 0.58, 1.0],
  );

  static const LinearGradient logoGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      rescueOrange,
      rescueOrangeDeep,
      alertCrimson,
    ],
  );

  static const LinearGradient reliefGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      reliefTeal,
      reliefTealBright,
    ],
  );

  static const LinearGradient darkCardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      slate900,
      slate950,
    ],
  );
}
