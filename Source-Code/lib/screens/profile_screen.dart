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
import '../widgets/responsive_container.dart';
import '../widgets/status_badge.dart';

/// User profile screen displaying local account info and sign-out action.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();
    final petProvider = context.watch<PetProvider>();
    final adoptionProvider = context.watch<AdoptionProvider>();
    final notificationProvider = context.watch<NotificationProvider>();
    final user = userProvider.currentUser;
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      child: ResponsiveContainer(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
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
                      const SizedBox(height: AppSpacing.sm),
                      StatusBadge(
                        label: (user?.role.name ?? 'adopter').toUpperCase(),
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
                            '${adoptionProvider.applications.length}',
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
