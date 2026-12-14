import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/router/routes.dart';
import 'package:sanad/core/theme/app_colors.dart';
import 'package:sanad/core/theme/app_text.dart';
import 'package:sanad/core/utils/arabic_digits.dart';
import 'package:sanad/core/utils/date_format.dart';
import 'package:sanad/core/widgets/field_style.dart';
import 'package:sanad/core/widgets/screen_header.dart';
import 'package:sanad/features/booking/domain/booking_request.dart';
import 'package:sanad/features/booking/presentation/widgets/picker_field.dart';
import 'package:sanad/features/places/domain/place.dart';
import 'package:sanad/features/places/presentation/place_card.dart';

/// Figma frame: C07 Booking
class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key, required this.place});

  final Place place;

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final TextEditingController _notes = TextEditingController();
  ServiceItem? _service;
  DateTime? _when;
  bool _submitted = false; // guards against double taps

  @override
  void dispose() {
    _notes.dispose();
    super.dispose();
  }

  void _toast(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _pickService() async {
    FocusScope.of(context).unfocus();
    final picked = await showModalBottomSheet<ServiceItem>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final service in widget.place.services)
              ListTile(
                title: Text(service.name, style: AppText.body),
                trailing: Text(
                  '${arDigits(service.price)} ج',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
                onTap: () => Navigator.of(sheetContext).pop(service),
              ),
          ],
        ),
      ),
    );
    if (picked == null || !mounted) return;
    setState(() => _service = picked);
  }

  Future<void> _pickDateTime() async {
    FocusScope.of(context).unfocus();
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _when ?? now,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: now.add(const Duration(days: 90)),
    );
    if (date == null || !mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_when ?? now),
    );
    if (time == null || !mounted) return;

    final picked = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    if (picked.isBefore(now)) {
      _toast('اختار موعد في المستقبل');
      return;
    }
    setState(() => _when = picked);
  }

  void _confirm() {
    if (_submitted) return;
    final service = _service;
    final when = _when;
    if (service == null || when == null) {
      _toast('اختار الخدمة والموعد الأول');
      return;
    }
    _submitted = true;
    final request = BookingRequest(
      place: widget.place,
      service: service,
      dateTime: when,
      notes: _notes.text.trim(),
    );
    // Remove booking/details/results from the stack: back from the
    // confirmation goes straight to Home.
    Navigator.of(context).pushNamedAndRemoveUntil(
      Routes.orderConfirmed,
      (route) => route.isFirst,
      arguments: request,
    );
  }

  @override
  Widget build(BuildContext context) {
    final when = _when;
    final total = _service?.price ?? widget.place.price;
    final totalText = total == null ? '—' : '${arDigits(total)} ج';

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                children: [
                  const ScreenHeader(title: 'طلب خدمة'),
                  const SizedBox(height: 16),
                  PlaceCard(place: widget.place, navigable: false),
                  const SizedBox(height: 16),
                  _Labeled(
                    label: 'نوع الخدمة',
                    child: PickerField(
                      hint: 'اختار الخدمة',
                      value: _service?.name,
                      onTap: _pickService,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _Labeled(
                    label: 'التاريخ والوقت',
                    child: PickerField(
                      hint: 'اختار الموعد',
                      value: when == null ? null : formatDateTime(when),
                      onTap: _pickDateTime,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _Labeled(
                    label: 'ملاحظات',
                    child: TextField(
                      controller: _notes,
                      minLines: 1,
                      maxLines: 4,
                      textInputAction: TextInputAction.newline,
                      keyboardType: TextInputType.multiline,
                      style: AppText.body,
                      decoration: const InputDecoration(
                        hintText: 'اكتب أي تفاصيل إضافية',
                        hintStyle: TextStyle(
                          fontSize: 12,
                          color: AppColors.muted,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                        border: kFieldBorder,
                        enabledBorder: kFieldBorder,
                        focusedBorder: kFieldFocusedBorder,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      const Text('الإجمالي', style: AppText.caption),
                      const Spacer(),
                      Text(
                        totalText,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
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
                  onPressed: _confirm,
                  child: const Text('تأكيد الطلب'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Labeled extends StatelessWidget {
  const _Labeled({required this.label, required this.child});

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
