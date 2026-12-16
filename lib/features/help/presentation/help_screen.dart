import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/theme/app_colors.dart';
import 'package:sanad/core/theme/app_text.dart';
import 'package:sanad/core/widgets/action_row.dart';
import 'package:sanad/core/widgets/app_search_field.dart';
import 'package:sanad/core/widgets/screen_header.dart';
import 'package:sanad/core/widgets/snack.dart';
import 'package:sanad/features/help/data/mock_faqs.dart';
import 'package:sanad/features/help/domain/faq_item.dart';

/// Figma frame: C22 Help & Support
class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key});

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  List<FaqItem> _visible = kFaqs;

  // Filtering happens when the text changes, not inside build().
  void _onQueryChanged(String query) {
    final q = query.trim();
    setState(() {
      _visible = q.isEmpty
          ? kFaqs
          : kFaqs.where((f) => f.question.contains(q)).toList();
    });
  }

  void _showAnswer(FaqItem faq) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(faq.question, style: AppText.title),
              const SizedBox(height: 10),
              Text(
                faq.answer,
                style: const TextStyle(
                  fontSize: 13,
                  height: 1.7,
                  color: AppColors.muted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        // One scroll view: the support card sits at the bottom when there is
        // room, and scrolls with the content on short screens / with keyboard.
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              sliver: SliverList.list(
                children: [
                  const ScreenHeader(title: 'المساعدة والدعم'),
                  const SizedBox(height: 16),
                  AppSearchField(
                    hint: 'ابحث في الأسئلة الشائعة',
                    onChanged: _onQueryChanged,
                  ),
                  const SizedBox(height: 14),
                ],
              ),
            ),
            if (_visible.isEmpty)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(
                    child: Text('مفيش نتايج مطابقة', style: AppText.caption),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverList.separated(
                  itemCount: _visible.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (_, i) => ActionRow(
                    icon: Icons.help_outline_rounded,
                    label: _visible[i].question,
                    onTap: () => _showAnswer(_visible[i]),
                  ),
                ),
              ),
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: _SupportCard(
                    onContact: () => showAppSnack(context, 'قريبًا'),
                    // TODO: open the support chat / call / WhatsApp.
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SupportCard extends StatelessWidget {
  const _SupportCard({required this.onContact});

  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.tint,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('محتاج مساعدة تانية؟', style: AppText.title),
            const SizedBox(height: 6),
            const Text('فريق الدعم جاهز يرد عليك.', style: AppText.caption),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              height: 44,
              child: FilledButton(
                onPressed: onContact,
                child: const Text('تواصل مع الدعم'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
