import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_routes.dart';
import '../constants/app_spacing.dart';
import '../providers/adoption_provider.dart';
import '../widgets/application_status_badge.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/responsive_container.dart';

/// Lists submitted adoption applications with status and navigation to details.
class ApplicationsScreen extends StatefulWidget {
  const ApplicationsScreen({super.key});

  @override
  State<ApplicationsScreen> createState() => _ApplicationsScreenState();
}

class _ApplicationsScreenState extends State<ApplicationsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<AdoptionProvider>().loadApplications();
      }
    });
  }

  String _formatDate(String iso) {
    if (iso.length >= 10) return iso.substring(0, 10);
    return iso.isEmpty ? 'Unknown date' : iso;
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AdoptionProvider>();
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('My Applications')),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.applications.isEmpty
              ? const EmptyStateView(
                  icon: Icons.assignment_outlined,
                  title: 'No applications yet',
                  message:
                      'When you apply to adopt a pet, you can track its status here.',
                )
              : ResponsiveContainer(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 760),
                    child: ListView.separated(
                      itemCount: provider.applications.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: AppSpacing.md),
                      itemBuilder: (context, index) {
                        final app = provider.applications[index];
                        return Card(
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () => Navigator.pushNamed(
                              context,
                              AppRoutes.applicationDetail,
                              arguments: app,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(AppSpacing.md),
                              child: Row(
                                children: [
                                  const CircleAvatar(
                                    backgroundColor: AppColors.primaryLight,
                                    child: Icon(
                                      Icons.pets,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.md),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          app.petName,
                                          style: textTheme.titleMedium,
                                        ),
                                        const SizedBox(height: AppSpacing.xxs),
                                        Text(
                                          'ID: ${app.id}',
                                          style: textTheme.bodyMedium,
                                        ),
                                        Text(
                                          'Submitted: ${_formatDate(app.createdAtIso)}',
                                          style: textTheme.bodyMedium,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.sm),
                                  ApplicationStatusBadge(status: app.status),
                                  const SizedBox(width: AppSpacing.xs),
                                  const Icon(
                                    Icons.chevron_right,
                                    color: AppColors.textMuted,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
    );
  }
}
