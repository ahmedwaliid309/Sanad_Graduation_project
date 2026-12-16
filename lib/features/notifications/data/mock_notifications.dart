import 'package:sanad/features/notifications/domain/app_notification.dart';

// TODO: replace with notifications from the backend.
const List<AppNotification> kNotifications = [
  AppNotification(
    kind: NotificationKind.accepted,
    title: 'تم قبول طلبك',
    body: 'عيادة [الاسم] قبلت طلبك',
    time: 'منذ ٥ دقايق',
  ),
  AppNotification(
    kind: NotificationKind.onTheWay,
    title: 'مقدم الخدمة في الطريق',
    body: 'هيوصلك خلال ٦ دقايق',
    time: 'منذ ١٥ دقيقة',
  ),
  AppNotification(
    kind: NotificationKind.rate,
    title: 'قيّم تجربتك',
    body: 'احكيلنا عن آخر خدمة',
    time: 'أمس',
  ),
  AppNotification(
    kind: NotificationKind.offer,
    title: 'عرض قريب منك',
    body: 'خصم على الكشف لحد [التاريخ]',
    time: 'أمس',
  ),
];
