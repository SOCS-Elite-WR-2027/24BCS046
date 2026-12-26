import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../providers/shelter_provider.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/responsive_container.dart';
import '../widgets/status_badge.dart';

/// Displays partner animal shelters from local sample data.
class SheltersScreen extends StatelessWidget {
  const SheltersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ShelterProvider>();

    Widget content;
    if (provider.isLoading) {
      content = const Center(child: CircularProgressIndicator());
    } else if (provider.errorMessage != null) {
      content = EmptyStateView(
        icon: Icons.error_outline,
        title: 'Could not load shelters',
        message: provider.errorMessage!,
        actionLabel: 'Retry',
        onAction: provider.loadShelters,
      );
    } else if (provider.shelters.isEmpty) {
      content = const EmptyStateView(
        icon: Icons.home_work_outlined,
        title: 'No shelters available',
        message: 'Partner shelters will appear here once configured.',
      );
    } else {
      final shelters = provider.shelters;
      content = ResponsiveContainer(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: ListView.separated(
            itemCount: shelters.length,
            separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
            itemBuilder: (context, index) {
              final shelter = shelters[index];
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              shelter.name,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                          ),
                          if (shelter.isVerified)
                            const StatusBadge(
                              label: 'Verified',
                              icon: Icons.verified,
                            ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        '${shelter.address}, ${shelter.city}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        shelter.description,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Wrap(
                        spacing: AppSpacing.md,
                        runSpacing: AppSpacing.xs,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.phone_outlined,
                                size: 16,
                                color: AppColors.textMuted,
                              ),
                              const SizedBox(width: AppSpacing.xxs),
                              Text(shelter.phone),
                            ],
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.email_outlined,
                                size: 16,
                                color: AppColors.textMuted,
                              ),
                              const SizedBox(width: AppSpacing.xxs),
                              Text(shelter.email),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Partner Shelters')),
      body: content,
    );
  }
}
