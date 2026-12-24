import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_routes.dart';
import '../constants/app_spacing.dart';
import '../models/adoption_application_model.dart';
import '../providers/adoption_provider.dart';
import '../providers/pet_provider.dart';
import '../providers/user_provider.dart';
import '../widgets/app_button.dart';
import '../widgets/application_status_badge.dart';
import '../widgets/responsive_container.dart';

/// Admin dashboard displaying app totals and application status controls.
class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  String _formatDate(String iso) {
    if (iso.length >= 10) return iso.substring(0, 10);
    return iso.isEmpty ? 'Unknown' : iso;
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();
    final petProvider = context.watch<PetProvider>();
    final adoptionProvider = context.watch<AdoptionProvider>();
    final applications = adoptionProvider.applications;
    final textTheme = Theme.of(context).textTheme;

    final pendingCount = applications
        .where(
          (a) =>
              a.status == ApplicationStatus.submitted ||
              a.status == ApplicationStatus.underReview,
        )
        .length;
    final approvedCount = applications
        .where((a) => a.status == ApplicationStatus.approved)
        .length;
    final rejectedCount = applications
        .where((a) => a.status == ApplicationStatus.rejected)
        .length;

    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Overview', style: textTheme.headlineMedium),
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.md,
                  runSpacing: AppSpacing.md,
                  children: [
                    _StatCard(
                      label: 'Total Users',
                      value: '${userProvider.totalUsers}',
                      icon: Icons.people_outline,
                      color: AppColors.info,
                      backgroundColor: AppColors.infoLight,
                    ),
                    _StatCard(
                      label: 'Total Pets',
                      value: '${petProvider.allPets.length}',
                      icon: Icons.pets,
                      color: AppColors.primary,
                      backgroundColor: AppColors.primaryLight,
                    ),
                    _StatCard(
                      label: 'Applications',
                      value: '${applications.length}',
                      icon: Icons.assignment_outlined,
                      color: AppColors.secondary,
                      backgroundColor: AppColors.secondaryLight,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  children: [
                    Chip(label: Text('Pending: $pendingCount')),
                    Chip(label: Text('Approved: $approvedCount')),
                    Chip(label: Text('Rejected: $rejectedCount')),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Align(
                  alignment: Alignment.centerLeft,
                  child: AppButton(
                    label: 'Manage Shelter Pets',
                    icon: Icons.home_work_outlined,
                    variant: AppButtonVariant.secondary,
                    onPressed: () => Navigator.pushNamed(
                      context,
                      AppRoutes.shelterManagement,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  'Manage Adoption Applications',
                  style: textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.sm),
                if (applications.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Text(
                        'No adoption applications have been submitted yet.',
                        style: textTheme.bodyMedium,
                      ),
                    ),
                  )
                else
                  ...applications.map(
                    (app) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: InkWell(
                                      onTap: () => Navigator.pushNamed(
                                        context,
                                        AppRoutes.applicationDetail,
                                        arguments: app,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${app.petName} • ${app.applicantName}',
                                            style: textTheme.titleMedium,
                                          ),
                                          const SizedBox(
                                            height: AppSpacing.xxs,
                                          ),
                                          Text(
                                            'ID: ${app.id} • ${_formatDate(app.createdAtIso)}',
                                            style: textTheme.bodyMedium,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.sm),
                                  ApplicationStatusBadge(status: app.status),
                                ],
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              Wrap(
                                spacing: AppSpacing.xs,
                                runSpacing: AppSpacing.xs,
                                children: [
                                  TextButton.icon(
                                    onPressed: () =>
                                        adoptionProvider.updateStatus(
                                      app.id,
                                      ApplicationStatus.submitted,
                                    ),
                                    icon: const Icon(
                                      Icons.hourglass_bottom_rounded,
                                      size: 16,
                                    ),
                                    label: const Text('Pending'),
                                  ),
                                  TextButton.icon(
                                    onPressed: () =>
                                        adoptionProvider.updateStatus(
                                      app.id,
                                      ApplicationStatus.approved,
                                    ),
                                    icon: const Icon(
                                      Icons.check_circle_outline,
                                      size: 16,
                                      color: AppColors.success,
                                    ),
                                    label: const Text(
                                      'Approve',
                                      style: TextStyle(color: AppColors.success),
                                    ),
                                  ),
                                  TextButton.icon(
                                    onPressed: () =>
                                        adoptionProvider.updateStatus(
                                      app.id,
                                      ApplicationStatus.rejected,
                                    ),
                                    icon: const Icon(
                                      Icons.cancel_outlined,
                                      size: 16,
                                      color: AppColors.error,
                                    ),
                                    label: const Text(
                                      'Reject',
                                      style: TextStyle(color: AppColors.error),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.backgroundColor,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SizedBox(
      width: 220,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: backgroundColor,
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      value,
                      style: textTheme.headlineMedium?.copyWith(color: color),
                    ),
                    Text(label, style: textTheme.bodyMedium),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
