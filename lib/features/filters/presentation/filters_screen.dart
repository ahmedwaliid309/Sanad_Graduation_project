import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/router/routes.dart';
import 'package:sanad/core/widgets/app_search_field.dart';
import 'package:sanad/core/widgets/screen_header.dart';
import 'package:sanad/features/filters/presentation/widgets/option_group.dart';
import 'package:sanad/features/places/domain/filters.dart';
import 'package:sanad/features/places/domain/place.dart';

/// Figma frame: C02 Search & Filters
class FiltersScreen extends StatefulWidget {
  const FiltersScreen({super.key});

  @override
  State<FiltersScreen> createState() => _FiltersScreenState();
}

class _FiltersScreenState extends State<FiltersScreen> {
  Filters _filters = Filters.design;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                children: [
                  const ScreenHeader(title: 'البحث والفلاتر'),
                  const SizedBox(height: 20),
                  const AppSearchField(),
                  const SizedBox(height: 20),
                  OptionGroup<CategoryFilter>(
                    title: 'التصنيف',
                    value: _filters.category,
                    options: const [
                      ('الكل', CategoryFilter.all),
                      ('عيادات', CategoryFilter.clinics),
                      ('صيدليات', CategoryFilter.pharmacies),
                      ('حرفيين', CategoryFilter.craftsmen),
                    ],
                    onChanged: (v) => setState(
                      () => _filters = _filters.copyWith(category: v),
                    ),
                  ),
                  const SizedBox(height: 20),
                  OptionGroup<int>(
                    title: 'المسافة',
                    value: _filters.maxDistanceKm,
                    options: const [
                      ('١٠ كم', 10),
                      ('٥ كم', 5),
                      ('٣ كم', 3),
                      ('١ كم', 1),
                    ],
                    onChanged: (v) => setState(
                      () => _filters = _filters.copyWith(maxDistanceKm: v),
                    ),
                  ),
                  const SizedBox(height: 20),
                  OptionGroup<double>(
                    title: 'التقييم',
                    value: _filters.minRating,
                    options: const [('٤+', 4.0), ('٣+', 3.0), ('الكل', 0.0)],
                    onChanged: (v) => setState(
                      () => _filters = _filters.copyWith(minRating: v),
                    ),
                  ),
                  const SizedBox(height: 20),
                  OptionGroup<PriceTier?>(
                    title: 'السعر',
                    value: _filters.tier,
                    options: const [
                      ('مرتفع', PriceTier.high),
                      ('متوسط', PriceTier.medium),
                      ('اقتصادي', PriceTier.economy),
                    ],
                    onChanged: (v) =>
                        setState(() => _filters = _filters.copyWith(tier: v)),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton(
                  onPressed: () =>
                      Navigator.of(context)
                          .pushNamed(Routes.results, arguments: _filters),
                  child: const Text('عرض النتائج'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
