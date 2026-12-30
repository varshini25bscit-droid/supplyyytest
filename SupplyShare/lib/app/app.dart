import 'package:material_ui/material_ui.dart';
import 'package:supplyshare/app/theme/app_theme.dart';
import 'package:supplyshare/core/constants/app_constants.dart';
import 'package:supplyshare/features/home/presentation/home_screen.dart';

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
      home: const HomeScreen(),
    );
  }
}
