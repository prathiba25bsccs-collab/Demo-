import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state_view.dart';

/// Searchable and filterable fines list view hosted inside [ResponsiveAppShell].
class FinesListScreen extends StatelessWidget {
  const FinesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyStateView(
      icon: Icons.receipt_long_outlined,
      title: 'No traffic fines logged',
      message: 'Search, status filters, and fine logging will be completed in Milestone M3.',
    );
  }
}
