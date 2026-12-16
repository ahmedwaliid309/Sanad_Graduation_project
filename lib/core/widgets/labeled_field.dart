import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/theme/app_text.dart';

/// Small bold label above a form control.
class LabeledField extends StatelessWidget {
  const LabeledField({super.key, required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppText.body),
        const SizedBox(height: 8),
        child,
      ],
    );
  }
}
