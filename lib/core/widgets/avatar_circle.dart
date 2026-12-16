import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/theme/app_colors.dart';

/// Round avatar: the user's [image] if there is one, otherwise a person icon.
class AvatarCircle extends StatelessWidget {
  const AvatarCircle({super.key, required this.size, this.image});

  final double size;
  final ImageProvider? image;

  @override
  Widget build(BuildContext context) {
    final photo = image;
    final placeholder = Icon(
      Icons.person_outline_rounded,
      size: size * 0.42,
      color: AppColors.primary,
    );

    return SizedBox.square(
      dimension: size,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          color: AppColors.tint,
          shape: BoxShape.circle,
        ),
        child: photo == null
            ? placeholder
            : ClipOval(
                child: Image(
                  // Decode at avatar size (x3 for dense screens), not full size.
                  image: ResizeImage(photo, width: (size * 3).round()),
                  width: size,
                  height: size,
                  fit: BoxFit.cover,
                  gaplessPlayback: true,
                  errorBuilder: (_, _, _) => placeholder,
                ),
              ),
      ),
    );
  }
}
