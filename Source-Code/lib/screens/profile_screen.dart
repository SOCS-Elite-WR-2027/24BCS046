import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_routes.dart';
import '../constants/app_spacing.dart';
import '../providers/adoption_provider.dart';
import '../providers/notification_provider.dart';
import '../providers/pet_provider.dart';
import '../providers/user_provider.dart';
import '../widgets/app_button.dart';
import '../widgets/application_status_badge.dart';
import '../widgets/responsive_container.dart';
import '../widgets/status_badge.dart';

/// User profile screen with profile editing, adoption history, and management links.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  String _formatDate(String iso) {
    if (iso.length >= 10) return iso.substring(0, 10);
    return iso.isEmpty ? 'Unknown date' : iso;
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();
    final petProvider = context.watch<PetProvider>();
    final adoptionProvider = context.watch<AdoptionProvider>();
    final notificationProvider = context.watch<NotificationProvider>();
    final user = userProvider.currentUser;
    final history = adoptionProvider.applications;
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      child: ResponsiveContainer(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Profile', style: textTheme.headlineMedium),
              const SizedBox(height: AppSpacing.md),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 36,
                        backgroundColor: AppColors.primaryLight,
                        child: Icon(
                          Icons.person_outline,
                          size: 36,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        userProvider.displayName,
                        style: textTheme.titleLarge,
                      ),
                      const SizedBox(height: AppSpacing.xxs),
                      Text(
                        user?.email ?? 'guest@furryfriends.local',
                        style: textTheme.bodyMedium,
                      ),
                      if (user?.phone.isNotEmpty == true) ...[
                        const SizedBox(height: AppSpacing.xxs),
                        Text(user!.phone, style: textTheme.bodyMedium),
                      ],
                      if (user?.city.isNotEmpty == true) ...[
                        const SizedBox(height: AppSpacing.xxs),
                        Text(user!.city, style: textTheme.bodyMedium),
                      ],
                      const SizedBox(height: AppSpacing.sm),
                      StatusBadge(
                        label: (user?.role.name ?? 'adopter').toUpperCase(),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      AppButton(
                        label: 'Edit Profile',
                        icon: Icons.edit_outlined,
                        variant: AppButtonVariant.secondary,
                        onPressed: () => Navigator.pushNamed(
                          context,
                          AppRoutes.editProfile,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(
                        Icons.favorite_outline,
                        color: AppColors.primary,
                      ),
                      title: const Text('Saved Favorites'),
                      trailing: Text(
                        '${petProvider.favoritePets.length}',
                        style: textTheme.titleMedium,
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(
                        Icons.assignment_outlined,
                        color: AppColors.primary,
                      ),
                      title: const Text('My Applications'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '${history.length}',
                            style: textTheme.titleMedium,
                          ),
                          const SizedBox(width: AppSpacing.xxs),
                          const Icon(
                            Icons.chevron_right,
                            color: AppColors.textMuted,
                          ),
                        ],
                      ),
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.applications,
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(
                        Icons.notifications_outlined,
                        color: AppColors.primary,
                      ),
                      title: const Text('Notifications'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '${notificationProvider.unreadCount}',
                            style: textTheme.titleMedium,
                          ),
                          const SizedBox(width: AppSpacing.xxs),
                          const Icon(
                            Icons.chevron_right,
                            color: AppColors.textMuted,
                          ),
                        ],
                      ),
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.notifications,
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(
                        Icons.location_city_outlined,
                        color: AppColors.secondary,
                      ),
                      title: const Text('Partner Shelters'),
                      subtitle: const Text('Browse verified rescue centers'),
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: AppColors.textMuted,
                      ),
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.shelters,
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(
                        Icons.home_work_outlined,
                        color: AppColors.secondary,
                      ),
                      title: const Text('Shelter Management'),
                      subtitle: const Text('Add, edit, or delete pet listings'),
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: AppColors.textMuted,
                      ),
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.shelterManagement,
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(
                        Icons.admin_panel_settings_outlined,
                        color: AppColors.secondary,
                      ),
                      title: const Text('Admin Dashboard'),
                      subtitle: const Text('Stats & application management'),
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: AppColors.textMuted,
                      ),
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.adminDashboard,
                      ),
                    ),
                    const Divider(height: 1),
                    const ListTile(
                      leading: Icon(
                        Icons.storage_outlined,
                        color: AppColors.secondary,
                      ),
                      title: Text('Storage Mode'),
                      trailing: Text('Local Demo'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text('Adoption History', style: textTheme.titleLarge),
              const SizedBox(height: AppSpacing.sm),
              if (history.isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Text(
                      'No adoption applications yet. Apply for a pet to see your history here.',
                      style: textTheme.bodyMedium,
                    ),
                  ),
                )
              else
                ...history.take(5).map(
                      (app) => Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: Card(
                          clipBehavior: Clip.antiAlias,
                          child: ListTile(
                            leading: const CircleAvatar(
                              backgroundColor: AppColors.primaryLight,
                              child: Icon(
                                Icons.pets,
                                color: AppColors.primary,
                              ),
                            ),
                            title: Text(app.petName),
                            subtitle: Text(
                              'Submitted ${_formatDate(app.createdAtIso)}',
                            ),
                            trailing:
                                ApplicationStatusBadge(status: app.status),
                            onTap: () => Navigator.pushNamed(
                              context,
                              AppRoutes.applicationDetail,
                              arguments: app,
                            ),
                          ),
                        ),
                      ),
                    ),
              const SizedBox(height: AppSpacing.lg),
              AppButton(
                label: 'Sign Out',
                icon: Icons.logout_rounded,
                variant: AppButtonVariant.secondary,
                expand: true,
                onPressed: () async {
                  await userProvider.signOut();
                  if (!context.mounted) return;
                  Navigator.pushReplacementNamed(context, AppRoutes.login);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
