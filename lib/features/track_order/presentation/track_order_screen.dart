import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/theme/app_text.dart';
import 'package:sanad/core/utils/arabic_digits.dart';
import 'package:sanad/features/booking/domain/booking_request.dart';
import 'package:sanad/features/places/presentation/place_card.dart';
import 'package:sanad/features/track_order/presentation/widgets/map_placeholder.dart';
import 'package:sanad/features/track_order/presentation/widgets/order_steps.dart';

/// Figma frame: C10 Track Order
class TrackOrderScreen extends StatelessWidget {
  const TrackOrderScreen({super.key, required this.request});

  final BookingRequest request;

  // TODO: drive this from the real order status (API / stream).
  static const _doneSteps = 2;

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.paddingOf(context);

    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero, // map goes under the status bar
        children: [
          MapPlaceholder(topInset: padding.top),
          Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + padding.bottom),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('حالة الطلب', style: AppText.title),
                const SizedBox(height: 12),
                const OrderSteps(doneCount: _doneSteps),
                const SizedBox(height: 16),
                PlaceCard(
                  place: request.place,
                  navigable: false,
                  priceText: '—',
                  metaText: arDigits('6 دقايق · في الطريق'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
