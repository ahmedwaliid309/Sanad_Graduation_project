import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/router/routes.dart';
import 'package:sanad/core/theme/app_colors.dart';
import 'package:sanad/core/theme/app_text.dart';
import 'package:sanad/core/utils/arabic_digits.dart';
import 'package:sanad/core/widgets/back_circle_button.dart';
import 'package:sanad/features/places/domain/place.dart';

const _sectionStyle = TextStyle(
  fontSize: 14,
  fontWeight: FontWeight.w800,
  color: AppColors.ink,
);

const _statValueStyle = TextStyle(
  fontSize: 15,
  fontWeight: FontWeight.w800,
  color: AppColors.primary,
);

/// Figma frame: C05 Provider Details
class ProviderDetailsScreen extends StatelessWidget {
  const ProviderDetailsScreen({super.key, required this.place});

  final Place place;

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;
    final isClinic = place.kind == PlaceKind.clinic;
    final priceText = place.price == null ? '—' : '${arDigits(place.price!)} ج';

    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton(
              onPressed: () =>
                  Navigator.of(context)
                      .pushNamed(Routes.booking, arguments: place),
              child: const Text('احجز الآن'),
            ),
          ),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _HeroBlock(topInset: topInset)),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
            sliver: SliverList.list(
              children: [
                Text(
                  place.name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${place.specialty} · ${arDigits(place.distanceKm)} كم منك',
                  style: AppText.caption,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        label: 'التقييم',
                        value: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              size: 16,
                              color: AppColors.primary,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              arDigits(place.rating),
                              style: _statValueStyle,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _StatCard(
                        label: 'المسافة',
                        value: Text(
                          '${arDigits(place.distanceKm)} كم',
                          style: _statValueStyle,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _StatCard(
                        label: isClinic ? 'الكشف' : 'السعر',
                        value: Text(priceText, style: _statValueStyle),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Text('نبذة', style: _sectionStyle),
                const SizedBox(height: 8),
                Text(
                  place.about,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.6,
                    color: AppColors.muted,
                  ),
                ),
                if (place.services.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  const Text('الخدمات', style: _sectionStyle),
                  const SizedBox(height: 10),
                  for (final service in place.services)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _ServiceRow(service: service),
                    ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroBlock extends StatelessWidget {
  const _HeroBlock({required this.topInset});

  final double topInset;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180 + topInset,
      child: ColoredBox(
        color: AppColors.tint,
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.only(top: topInset),
              child: const Center(
                child: Icon(Icons.add, size: 64, color: AppColors.primary),
              ),
            ),
            PositionedDirectional(
              start: 20, // right side in RTL
              top: topInset + 12,
              child: const BackCircleButton(),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.value, required this.label});

  final Widget value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            value,
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(fontSize: 11, color: AppColors.muted),
            ),
          ],
        ),
      ),
    );
  }
}

class _ServiceRow extends StatelessWidget {
  const _ServiceRow({required this.service});

  final ServiceItem service;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Expanded(child: Text(service.name, style: AppText.body)),
            Text(
              '${arDigits(service.price)} ج',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
