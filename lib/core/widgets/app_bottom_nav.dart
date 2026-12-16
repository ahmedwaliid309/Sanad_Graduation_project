import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/router/routes.dart';
import 'package:sanad/core/theme/app_colors.dart';

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const _items = [
    (Icons.home_outlined, 'الرئيسية'),
    (Icons.format_list_bulleted_rounded, 'الطلبات'),
    (Icons.chat_bubble_outline_rounded, 'المحادثة'),
    (Icons.person_outline_rounded, 'حسابي'),
  ];

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: [
              for (var i = 0; i < _items.length; i++)
                Expanded(
                  child: InkWell(
                    onTap: () => onTap(i),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _items[i].$1,
                          size: 22,
                          color: i == currentIndex
                              ? AppColors.primary
                              : AppColors.muted,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _items[i].$2,
                          style: TextStyle(
                            fontSize: 10,
                            color: i == currentIndex
                                ? AppColors.primary
                                : AppColors.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One place that decides what each bottom-nav tab does.
/// [current] is the tab the calling screen belongs to.
///   0 الرئيسية -> back to Home
///   3 حسابي    -> Account (or back to it if we are deeper inside it)
///   1 الطلبات / 2 المحادثة -> screens not built yet.
void handleBottomNavTap(
  BuildContext context,
  int index, {
  required int current,
}) {
  final navigator = Navigator.of(context);
  if (index == 0) {
    navigator.popUntil((route) => route.isFirst);
  } else if (index == 3) {
    if (current == 3) {
      navigator.popUntil(ModalRoute.withName(Routes.account));
    } else {
      navigator.pushNamed(Routes.account);
    }
  }
  // TODO: index 1 (orders) and 2 (chat) once their screens exist.
}
