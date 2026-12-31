import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state_view.dart';

/// Vehicle management view hosted inside [ResponsiveAppShell].
class VehiclesScreen extends StatelessWidget {
  const VehiclesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyStateView(
      icon: Icons.directions_car_outlined,
      title: 'No vehicles added',
      message: 'Add and manage tracked vehicles starting in Milestone M2.',
    );
  }
}
