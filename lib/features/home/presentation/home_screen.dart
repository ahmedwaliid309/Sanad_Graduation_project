import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/router/routes.dart';
import 'package:sanad/core/theme/app_text.dart';
import 'package:sanad/core/widgets/app_bottom_nav.dart';
import 'package:sanad/core/widgets/app_search_field.dart';
import 'package:sanad/features/home/presentation/widgets/categories.dart';
import 'package:sanad/features/home/presentation/widgets/emergency_card.dart';
import 'package:sanad/features/home/presentation/widgets/home_header.dart';
import 'package:sanad/features/places/data/mock_places.dart';
import 'package:sanad/features/places/domain/filters.dart';
import 'package:sanad/features/places/presentation/place_card.dart';

/// Figma frame: C01 Home
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openResults(BuildContext context, Filters filters) =>
      Navigator.of(context).pushNamed(Routes.results, arguments: filters);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: AppBottomNav(
        currentIndex: 0,
        onTap: (i) => handleBottomNavTap(context, i, current: 0),
      ),
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              sliver: SliverList.list(
                children: [
                  const HomeHeader(),
                  const SizedBox(height: 20),
                  const Text('محتاج مساعدة؟', style: AppText.hero),
                  const SizedBox(height: 4),
                  const Text(
                    'بنوصلك لأقرب مقدم خدمة ليك',
                    style: AppText.caption,
                  ),
                  const SizedBox(height: 16),
                  AppSearchField(
                    onTap: () =>
                        Navigator.of(context).pushNamed(Routes.filters),
                  ),
                  const SizedBox(height: 16),
                  EmergencyCard(
                    onPressed: () {
                      // TODO: start emergency request flow.
                    },
                  ),
                  const SizedBox(height: 16),
                  Categories(
                    onSelect: (c) =>
                        _openResults(context, Filters(category: c)),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      const Text('الأقرب ليك', style: AppText.title),
                      const Spacer(),
                      TextButton(
                        onPressed: () => _openResults(context, Filters.none),
                        child: const Text('عرض الكل'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              sliver: SliverList.separated(
                itemCount: kNearby.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (_, i) =>
                    PlaceCard(key: ValueKey(kNearby[i].id), place: kNearby[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
