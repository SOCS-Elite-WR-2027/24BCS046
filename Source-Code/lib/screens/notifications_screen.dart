import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../providers/notification_provider.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/responsive_container.dart';

/// Displays local status-change notifications with read/unread tracking.
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  String _formatDate(String iso) {
    if (iso.length >= 16) return iso.substring(0, 16).replaceFirst('T', ' ');
    return iso;
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NotificationProvider>();
    final items = provider.notifications;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          if (provider.unreadCount > 0)
            TextButton(
              onPressed: provider.markAllRead,
              child: const Text('Mark all read'),
            ),
        ],
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : items.isEmpty
              ? const EmptyStateView(
                  icon: Icons.notifications_none_rounded,
                  title: 'No notifications yet',
                  message:
                      'Updates on your adoption applications will appear here.',
                )
              : ResponsiveContainer(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 720),
                    child: ListView.separated(
                      itemCount: items.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: AppSpacing.sm),
                      itemBuilder: (context, index) {
                        final item = items[index];
                        return Card(
                          color: item.isRead
                              ? AppColors.surface
                              : AppColors.primaryLight,
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: item.isRead
                                  ? AppColors.surfaceVariant
                                  : AppColors.primary,
                              child: Icon(
                                Icons.notifications_active_outlined,
                                color: item.isRead
                                    ? AppColors.textSecondary
                                    : Colors.white,
                              ),
                            ),
                            title: Text(
                              item.title,
                              style: textTheme.titleMedium,
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: AppSpacing.xxs),
                                Text(item.body),
                                const SizedBox(height: AppSpacing.xxs),
                                Text(
                                  _formatDate(item.createdAtIso),
                                  style: textTheme.bodyMedium?.copyWith(
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            onTap: item.isRead
                                ? null
                                : () => provider.markAsRead(item.id),
                          ),
                        );
                      },
                    ),
                  ),
                ),
    );
  }
}
