import 'package:material_ui/material_ui.dart';
import 'package:supplyshare/screens/home_screen.dart';

/// Centralized route names and route generator for SupplyShare.
class AppRoutes {
  const AppRoutes._();

  static const String home = '/';

  /// Named routes registered in [MaterialApp].
  static Map<String, WidgetBuilder> get routes => <String, WidgetBuilder>{
        home: (_) => const HomeScreen(),
      };
}
