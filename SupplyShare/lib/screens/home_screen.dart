import 'package:material_ui/material_ui.dart';
import 'package:supplyshare/components/app_scaffold.dart';
import 'package:supplyshare/core/constants/app_constants.dart';
import 'package:supplyshare/widgets/empty_state_view.dart';

/// Initial home screen for the SupplyShare application.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(
      title: AppConstants.appTitle,
      body: EmptyStateView(
        icon: Icons.inventory_2_outlined,
        title: AppConstants.appTitle,
        subtitle: 'Ready for development',
      ),
    );
  }
}
