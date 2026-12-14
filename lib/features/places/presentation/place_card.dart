import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/router/routes.dart';
import 'package:sanad/core/theme/app_colors.dart';
import 'package:sanad/core/theme/app_text.dart';
import 'package:sanad/core/utils/arabic_digits.dart';
import 'package:sanad/features/places/domain/place.dart';

/// Shared by Home, Results, Booking and Track Order.
///
/// * [navigable] — tapping opens the provider details (set false on screens
///   where the card is only informational).
/// * [priceText] / [metaText] — override the default second line.
class PlaceCard extends StatelessWidget {
  const PlaceCard({
    super.key,
    required this.place,
    this.navigable = true,
    this.priceText,
    this.metaText,
  });

  final Place place;
  final bool navigable;
  final String? priceText;
  final String? metaText;

  @override
  Widget build(BuildContext context) {
    final price =
        priceText ??
        (place.price == null ? '—' : '${arDigits(place.price!)} ج');
    final meta =
        metaText ?? '${arDigits(place.distanceKm)} كم · ${place.status}';

    return Material(
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        onTap: navigable
            ? () =>
                  Navigator.of(context)
                      .pushNamed(Routes.providerDetails, arguments: place)
            : null,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          size: 14,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          arDigits(place.rating),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            place.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: AppColors.ink,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(price, style: AppText.caption),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            meta,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.caption,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              const _PlusBadge(),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlusBadge extends StatelessWidget {
  const _PlusBadge();

  @override
  Widget build(BuildContext context) {
    return const SizedBox.square(
      dimension: 40,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.tint,
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        child: Icon(Icons.add, color: AppColors.primary, size: 22),
      ),
    );
  }
}
