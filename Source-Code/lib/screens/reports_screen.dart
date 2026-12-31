import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state_view.dart';

/// Spending and category breakdown reports screen stub (Milestone M6).
class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reports')),
      body: const EmptyStateView(
        icon: Icons.bar_chart_outlined,
        title: 'No report data yet',
        message: 'Category breakdowns and monthly summaries will be completed in Milestone M6.',
      ),
    );
  }
}
