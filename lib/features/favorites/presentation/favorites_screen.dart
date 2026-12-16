import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/theme/app_text.dart';
import 'package:sanad/core/widgets/app_bottom_nav.dart';
import 'package:sanad/core/widgets/screen_header.dart';
import 'package:sanad/features/favorites/data/mock_favorites.dart';
import 'package:sanad/features/places/presentation/place_card.dart';

/// Figma frame: C20 Favorites
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: AppBottomNav(
        currentIndex: 3, // lives under the "حسابي" tab
        onTap: (i) => handleBottomNavTap(context, i, current: 3),
      ),
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            const SliverPadding(
              padding: EdgeInsets.fromLTRB(20, 16, 20, 16),
              sliver: SliverToBoxAdapter(child: ScreenHeader(title: 'المفضلة')),
            ),
            if (kFavorites.isEmpty)
              const SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Text('مفيش مفضلة لسه', style: AppText.caption),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                sliver: SliverList.separated(
                  itemCount: kFavorites.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (_, i) => PlaceCard(
                    key: ValueKey(kFavorites[i].id),
                    place: kFavorites[i],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
