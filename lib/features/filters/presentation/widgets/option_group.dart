import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/theme/app_text.dart';
import 'package:sanad/core/widgets/filter_chip_button.dart';

class OptionGroup<T> extends StatelessWidget {
  const OptionGroup({
    super.key,
    required this.title,
    required this.options,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final List<(String, T)> options;
  final T value;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppText.body),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (label, v) in options)
              FilterChipButton(
                label: label,
                selected: v == value,
                onTap: () => onChanged(v),
              ),
          ],
        ),
      ],
    );
  }
}
