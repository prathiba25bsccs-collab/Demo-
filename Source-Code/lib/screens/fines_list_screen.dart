import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state_view.dart';

/// Searchable and filterable fines list stub (Milestone M3).
class FinesListScreen extends StatelessWidget {
  const FinesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fines')),
      body: const EmptyStateView(
        icon: Icons.receipt_long_outlined,
        title: 'No traffic fines logged',
        message: 'Search, status filters, and fine logging will be completed in Milestone M3.',
      ),
    );
  }
}
