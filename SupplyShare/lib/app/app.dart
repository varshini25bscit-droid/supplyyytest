import 'package:material_ui/material_ui.dart';
import 'package:supplyshare/core/constants/app_constants.dart';
import 'package:supplyshare/navigation/app_routes.dart';
import 'package:supplyshare/themes/app_theme.dart';

/// Root widget for the SupplyShare application.
class SupplyShareApp extends StatelessWidget {
  const SupplyShareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      initialRoute: AppRoutes.splash,
      routes: AppRoutes.routes,
    );
  }
}
