import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';

/// Overview dashboard stub for TrafficFine Tracker (Milestone M5).
class OverviewScreen extends StatelessWidget {
  const OverviewScreen({super.key, this.onViewFines});

  final VoidCallback? onViewFines;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text(
            AppConstants.appName,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            AppConstants.appSubtitle,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Ready to track fines',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  const Text('Summary KPIs and upcoming due alerts will be implemented in Milestone M5.'),
                  if (onViewFines != null) ...[
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: onViewFines,
                      icon: const Icon(Icons.receipt_long),
                      label: const Text('View fines'),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
