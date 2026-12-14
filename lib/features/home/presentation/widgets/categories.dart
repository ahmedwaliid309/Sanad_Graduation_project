import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/theme/app_colors.dart';
import 'package:sanad/features/places/domain/filters.dart';

class Categories extends StatelessWidget {
  const Categories({super.key, required this.onSelect});

  final ValueChanged<CategoryFilter> onSelect;

  static const _items = [
    (Icons.add, 'عيادات', CategoryFilter.clinics),
    (Icons.medication_outlined, 'صيدليات', CategoryFilter.pharmacies),
    (Icons.water_drop_outlined, 'سباكة', CategoryFilter.craftsmen),
    (Icons.bolt_outlined, 'كهرباء', CategoryFilter.craftsmen),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < _items.length; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(
            child: _CategoryTile(
              icon: _items[i].$1,
              label: _items[i].$2,
              onTap: () => onSelect(_items[i].$3),
            ),
          ),
        ],
      ],
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Column(
            children: [
              DecoratedBox(
                decoration: const BoxDecoration(
                  color: AppColors.tint,
                  shape: BoxShape.circle,
                ),
                child: SizedBox.square(
                  dimension: 40,
                  child: Icon(icon, size: 20, color: AppColors.primary),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
