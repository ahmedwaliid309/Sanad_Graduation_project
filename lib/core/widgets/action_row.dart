import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/theme/app_colors.dart';

/// White rounded row: [icon badge] [label] [trailing].
/// Used by Account, Settings and Help. Default trailing is the "›" chevron.
class ActionRow extends StatelessWidget {
  const ActionRow({
    super.key,
    required this.icon,
    required this.label,
    this.onTap,
    this.trailing = const _Chevron(),
    this.destructive = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final Widget trailing;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              DecoratedBox(
                decoration: const BoxDecoration(
                  color: AppColors.tint,
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                child: SizedBox.square(
                  dimension: 32,
                  child: Icon(
                    icon,
                    size: 18,
                    color: destructive ? AppColors.danger : AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: destructive ? AppColors.danger : AppColors.ink,
                  ),
                ),
              ),
              trailing,
            ],
          ),
        ),
      ),
    );
  }
}

class _Chevron extends StatelessWidget {
  const _Chevron();

  @override
  Widget build(BuildContext context) {
    return const Icon(
      Icons.chevron_left,
      size: 20,
      color: AppColors.ink,
      textDirection: TextDirection.ltr, // keep "‹" like the design
    );
  }
}
