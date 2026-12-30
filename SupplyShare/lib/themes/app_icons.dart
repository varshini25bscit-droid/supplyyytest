import 'package:material_ui/material_ui.dart';
import 'package:supplyshare/themes/app_colors.dart';

/// Disaster-relief category metadata and iconography.
class ReliefCategoryVisual {
  const ReliefCategoryVisual({
    required this.label,
    required this.icon,
    required this.accentColor,
    required this.subtitle,
  });

  final String label;
  final IconData icon;
  final Color accentColor;
  final String subtitle;
}

/// Curated disaster-themed icons and category visuals for SupplyShare.
class AppIcons {
  const AppIcons._();

  static const IconData brandBeacon = Icons.health_and_safety_rounded;
  static const IconData sosAlert = Icons.emergency_rounded;
  static const IconData dispatch = Icons.local_shipping_rounded;
  static const IconData locationHub = Icons.share_location_rounded;

  static const List<ReliefCategoryVisual> reliefCategories = [
    ReliefCategoryVisual(
      label: 'Food & Water',
      icon: Icons.water_drop_rounded,
      accentColor: AppColors.reliefTealBright,
      subtitle: 'Clean water, rations & kits',
    ),
    ReliefCategoryVisual(
      label: 'Medical Aid',
      icon: Icons.medical_services_rounded,
      accentColor: AppColors.alertCrimson,
      subtitle: 'First aid, trauma & meds',
    ),
    ReliefCategoryVisual(
      label: 'Shelter & Warmth',
      icon: Icons.night_shelter_rounded,
      accentColor: AppColors.rescueOrange,
      subtitle: 'Tents, blankets & tarps',
    ),
    ReliefCategoryVisual(
      label: 'Power & Comms',
      icon: Icons.bolt_rounded,
      accentColor: AppColors.cautionAmber,
      subtitle: 'Generators, solar & radios',
    ),
  ];
}
