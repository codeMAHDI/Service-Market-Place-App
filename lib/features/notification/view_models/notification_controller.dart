import 'package:get/get.dart';
import '../models/notification_model.dart';

class NotificationController extends GetxController {
  var notifications = <NotificationModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadDummyNotifications();
  }

  void loadDummyNotifications() {
    notifications.assignAll([
      NotificationModel(
        id: '1',
        title: 'Booking Confirmed!',
        message: 'Your cleaning service for tomorrow at 10:00 AM has been confirmed.',
        time: '2 mins ago',
        isRead: false,
        type: 'booking',
      ),
      NotificationModel(
        id: '2',
        title: 'Payment Successful',
        message: 'A payment of \$50.00 was successfully processed for your recent service.',
        time: '1 hour ago',
        isRead: false,
        type: 'payment',
      ),
      NotificationModel(
        id: '3',
        title: 'New Service Provider Assigned',
        message: 'John Doe has been assigned to your upcoming service request.',
        time: '3 hours ago',
        isRead: true,
        type: 'system',
      ),
      NotificationModel(
        id: '4',
        title: 'Special Offer!',
        message: 'Get 20% off your next booking using code CLEAN20.',
        time: '1 day ago',
        isRead: true,
        type: 'offer',
      ),
    ]);
  }

  void markAsRead(String id) {
    var index = notifications.indexWhere((n) => n.id == id);
    if (index != -1) {
      var notification = notifications[index];
      notifications[index] = NotificationModel(
        id: notification.id,
        title: notification.title,
        message: notification.message,
        time: notification.time,
        isRead: true,
        type: notification.type,
      );
    }
  }

  void markAllAsRead() {
    for (int i = 0; i < notifications.length; i++) {
      notifications[i] = NotificationModel(
        id: notifications[i].id,
        title: notifications[i].title,
        message: notifications[i].message,
        time: notifications[i].time,
        isRead: true,
        type: notifications[i].type,
      );
    }
  }

  void deleteNotification(String id) {
    notifications.removeWhere((n) => n.id == id);
  }
}
