import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/permissions/app_permissions.dart';
import 'package:sanad/core/theme/app_colors.dart';
import 'package:sanad/core/theme/app_text.dart';
import 'package:sanad/core/utils/arabic_digits.dart';
import 'package:sanad/core/utils/platform_support.dart';
import 'package:sanad/core/widgets/avatar_circle.dart';
import 'package:sanad/core/widgets/field_style.dart';
import 'package:sanad/core/widgets/labeled_field.dart';
import 'package:sanad/core/widgets/permission_prompts.dart';
import 'package:sanad/core/widgets/picker_field.dart';
import 'package:sanad/core/widgets/screen_header.dart';
import 'package:sanad/core/widgets/snack.dart';
import 'package:sanad/features/account/data/areas.dart';
import 'package:sanad/features/account/data/profile_store.dart';
import 'package:sanad/features/account/domain/user_profile.dart';
import 'package:sanad/features/account/domain/validators.dart';

enum _PhotoAction { camera, gallery, remove }

/// Figma frame: C19 Edit Profile
/// Pops with the updated [UserProfile] when the user taps save.
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key, required this.profile});

  final UserProfile profile;

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  /// Ask for the photos permission before opening the gallery.
  /// Set to false to use only the system photo picker (needs no permission).
  static const bool _askGalleryPermission = true;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final ImagePicker _imagePicker = ImagePicker();
  late final TextEditingController _name;
  late final TextEditingController _phone;
  String? _area;
  ImageProvider? _photo;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.profile.name);
    _phone = TextEditingController(text: widget.profile.phone);
    _area = widget.profile.area;
    _photo = widget.profile.photo;
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  // ───────── photo ─────────

  Future<void> _changePhoto() async {
    FocusScope.of(context).unfocus();
    final action = await showModalBottomSheet<_PhotoAction>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isCameraSupported)
              ListTile(
                leading: const Icon(
                  Icons.photo_camera_outlined,
                  color: AppColors.primary,
                ),
                title: const Text('التقاط صورة', style: AppText.body),
                onTap: () =>
                    Navigator.of(sheetContext).pop(_PhotoAction.camera),
              ),
            ListTile(
              leading: const Icon(
                Icons.photo_library_outlined,
                color: AppColors.primary,
              ),
              title: const Text('اختيار من المعرض', style: AppText.body),
              onTap: () => Navigator.of(sheetContext).pop(_PhotoAction.gallery),
            ),
            if (_photo != null)
              ListTile(
                leading: const Icon(
                  Icons.delete_outline_rounded,
                  color: AppColors.danger,
                ),
                title: const Text(
                  'حذف الصورة',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.danger,
                  ),
                ),
                onTap: () =>
                    Navigator.of(sheetContext).pop(_PhotoAction.remove),
              ),
          ],
        ),
      ),
    );
    if (action == null || !mounted) return;

    switch (action) {
      case _PhotoAction.camera:
        await _pickPhoto(ImageSource.camera);
      case _PhotoAction.gallery:
        await _pickPhoto(ImageSource.gallery);
      case _PhotoAction.remove:
        setState(() => _photo = null);
    }
  }

  Future<void> _pickPhoto(ImageSource source) async {
    // Ask for the matching permission first (camera / photos).
    final permission = switch (source) {
      ImageSource.camera => AppPermission.camera,
      ImageSource.gallery =>
        _askGalleryPermission ? AppPermission.gallery : null,
    };
    if (permission != null) {
      final granted = await ensurePermission(
        context,
        permission,
        deniedMessage: permission == AppPermission.camera
            ? 'لازم توافق على صلاحية الكاميرا عشان تصوّر صورتك'
            : 'لازم توافق على صلاحية الصور عشان تختار صورتك',
      );
      if (!granted || !mounted) return;
    }

    try {
      // Downscale at pick time: keeps memory low and uploads small.
      final file = await _imagePicker.pickImage(
        source: source,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 85,
      );
      if (file == null || !mounted) return; // user cancelled
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      setState(() => _photo = MemoryImage(bytes));
    } on PlatformException catch (e) {
      if (!mounted) return;
      final denied = e.code.contains('access_denied');
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              denied
                  ? 'مفيش صلاحية للوصول. فعّلها من إعدادات الموبايل.'
                  : 'حصلت مشكلة وإحنا بنختار الصورة، جرّب تاني.',
            ),
            action: denied
                ? SnackBarAction(
                    label: 'الإعدادات',
                    onPressed: openSystemSettings,
                  )
                : null,
          ),
        );
    } catch (_) {
      if (!mounted) return;
      showAppSnack(context, 'حصلت مشكلة وإحنا بنختار الصورة، جرّب تاني.');
    }
  }

  // ───────── area ─────────

  Future<void> _pickArea() async {
    FocusScope.of(context).unfocus();
    final picked = await showModalBottomSheet<String>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final area in kAreas)
              ListTile(
                title: Text(area, style: AppText.body),
                trailing: area == _area
                    ? const Icon(Icons.check_rounded, color: AppColors.primary)
                    : null,
                onTap: () => Navigator.of(sheetContext).pop(area),
              ),
          ],
        ),
      ),
    );
    if (picked == null || !mounted) return;
    setState(() => _area = picked);
  }

  // ───────── save ─────────

  bool _saving = false; // guards against double taps

  Future<void> _save() async {
    final form = _formKey.currentState;
    if (_saving || form == null || !form.validate()) return;
    _saving = true;
    await ProfileStore.instance.update(
      UserProfile(
        name: _name.text.trim(),
        phone: enDigits(_phone.text.trim()), // always store ASCII digits
        area: _area,
        photo: _photo,
      ),
    );
    if (!mounted) return;
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                  children: [
                    const ScreenHeader(title: 'تعديل البيانات'),
                    const SizedBox(height: 16),
                    Center(child: AvatarCircle(size: 74, image: _photo)),
                    const SizedBox(height: 8),
                    Center(
                      child: TextButton(
                        onPressed: _changePhoto,
                        child: const Text('تغيير الصورة'),
                      ),
                    ),
                    const SizedBox(height: 12),
                    LabeledField(
                      label: 'الاسم بالكامل',
                      child: TextFormField(
                        controller: _name,
                        textInputAction: TextInputAction.next,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: validateName,
                        style: AppText.body,
                        decoration: appFieldDecoration(hint: 'اكتب اسمك'),
                      ),
                    ),
                    const SizedBox(height: 16),
                    LabeledField(
                      label: 'رقم الموبايل',
                      child: TextFormField(
                        controller: _phone,
                        keyboardType: TextInputType.phone,
                        textInputAction: TextInputAction.done,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: validateEgyptianMobile,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'[0-9٠-٩]'),
                          ),
                          LengthLimitingTextInputFormatter(11),
                        ],
                        style: AppText.body,
                        decoration: appFieldDecoration(hint: '01xxxxxxxxx'),
                      ),
                    ),
                    const SizedBox(height: 16),
                    LabeledField(
                      label: 'المنطقة',
                      child: PickerField(
                        hint: 'اختار منطقتك',
                        value: _area,
                        onTap: _pickArea,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton(
                  onPressed: _save,
                  child: const Text('حفظ التغييرات'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
