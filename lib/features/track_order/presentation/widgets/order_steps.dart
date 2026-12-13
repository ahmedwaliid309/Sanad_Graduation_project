import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/theme/app_colors.dart';
import 'package:sanad/core/theme/app_text.dart';

/// Vertical status list. The first [doneCount] steps are shown as done.
class OrderSteps extends StatelessWidget {
  const OrderSteps({super.key, required this.doneCount});

  final int doneCount;

  static const _labels = [
    'تم استلام الطلب',
    'مقدم الخدمة قبل الطلب',
    'تم تنفيذ الخدمة',
  ];

  static const _pendingStyle = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.muted,
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < _labels.length; i++)
          Padding(
            padding: EdgeInsets.only(bottom: i == _labels.length - 1 ? 0 : 12),
            child: Row(
              children: [
                _StepDot(done: i < doneCount),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    _labels[i],
                    style: i < doneCount ? AppText.body : _pendingStyle,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _StepDot extends StatelessWidget {
  const _StepDot({required this.done});

  final bool done;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 22,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: done ? AppColors.primary : AppColors.tint,
          shape: BoxShape.circle,
        ),
        child: done
            ? const Icon(Icons.check_rounded, size: 14, color: Colors.white)
            : null,
      ),
    );
  }
}
