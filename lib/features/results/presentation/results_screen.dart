import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/theme/app_text.dart';
import 'package:sanad/core/widgets/app_bottom_nav.dart';
import 'package:sanad/core/widgets/app_search_field.dart';
import 'package:sanad/core/widgets/filter_chip_button.dart';
import 'package:sanad/core/widgets/screen_header.dart';
import 'package:sanad/features/places/data/mock_places.dart';
import 'package:sanad/features/places/domain/filters.dart';
import 'package:sanad/features/places/domain/place.dart';
import 'package:sanad/features/places/domain/sort_mode.dart';
import 'package:sanad/features/places/presentation/place_card.dart';

/// Figma frame: C03 Results
class ResultsScreen extends StatefulWidget {
  const ResultsScreen({super.key, required this.filters});

  final Filters filters;

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  SortMode _sort = SortMode.nearest;
  late List<Place> _items;

  @override
  void initState() {
    super.initState();
    _items = _compute();
  }

  // Filtering/sorting runs only when inputs change — never inside build().
  List<Place> _compute() =>
      kPlaces.where(widget.filters.matches).toList()..sort(_sort.compare);

  void _setSort(SortMode mode) {
    if (mode == _sort) return;
    setState(() {
      _sort = mode;
      _items = _compute();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: AppBottomNav(
        currentIndex: 0,
        onTap: (i) {
          if (i == 0) Navigator.of(context).popUntil((r) => r.isFirst);
        },
      ),
      body: SafeArea(
        bottom: false,
        // One scroll view for the whole screen: header + list scroll together,
        // so nothing can overflow on short screens, landscape or with keyboard.
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ScreenHeader(title: widget.filters.resultsTitle),
                    const SizedBox(height: 16),
                    const AppSearchField(),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final mode in SortMode.values)
                          FilterChipButton(
                            label: mode.label,
                            selected: mode == _sort,
                            onTap: () => _setSort(mode),
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(_sort.caption, style: AppText.caption),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
            if (_items.isEmpty)
              const SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Text('مفيش نتائج مطابقة', style: AppText.caption),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                sliver: SliverList.separated(
                  itemCount: _items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (_, i) => PlaceCard(
                    key: ValueKey(_items[i].id),
                    place: _items[i],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}