import '../models/notification_item_model.dart';
import '../storage/local_storage_service.dart';

/// Contract for in-app notification persistence (local now, Firebase later).
abstract interface class NotificationRepository {
  Future<List<NotificationItemModel>> fetchNotifications();
  Future<void> saveNotifications(List<NotificationItemModel> items);
}

/// Local storage implementation of [NotificationRepository].
class LocalNotificationRepository implements NotificationRepository {
  LocalNotificationRepository(this._storage);

  static const String _notificationsKey = 'ff_notifications';
  final LocalStorageService _storage;

  @override
  Future<List<NotificationItemModel>> fetchNotifications() async {
    final list = await _storage.getJsonList(_notificationsKey);
    return list.map(NotificationItemModel.fromJson).toList();
  }

  @override
  Future<void> saveNotifications(List<NotificationItemModel> items) async {
    await _storage.setJsonList(
      _notificationsKey,
      items.map((e) => e.toJson()).toList(),
    );
  }
}
