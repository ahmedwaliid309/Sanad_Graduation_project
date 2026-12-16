import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/theme/app_text.dart';
import 'package:sanad/core/widgets/screen_header.dart';
import 'package:sanad/features/notifications/data/mock_notifications.dart';
import 'package:sanad/features/notifications/presentation/widgets/notification_tile.dart';

/// Figma frame: C17 Notifications
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            const SliverPadding(
              padding: EdgeInsets.fromLTRB(20, 16, 20, 16),
              sliver: SliverToBoxAdapter(
                child: ScreenHeader(title: 'الإشعارات'),
              ),
            ),
            if (kNotifications.isEmpty)
              const SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Text('مفيش إشعارات', style: AppText.caption),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                sliver: SliverList.separated(
                  itemCount: kNotifications.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (_, i) =>
                      NotificationTile(notification: kNotifications[i]),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
