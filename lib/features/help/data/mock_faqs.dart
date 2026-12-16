import 'package:sanad/features/help/domain/faq_item.dart';

// TODO: final wording / content from the product team (or the backend).
const List<FaqItem> kFaqs = [
  FaqItem(
    question: 'إزاي أطلب خدمة؟',
    answer:
        'اختار مقدم الخدمة من الصفحة الرئيسية أو من البحث، '
        'وادوس "احجز الآن"، وبعدها حدد الخدمة والموعد وأكّد الطلب.',
  ),
  FaqItem(
    question: 'إزاي بيشتغل نظام الطوارئ؟',
    answer:
        'من الصفحة الرئيسية دوس "اطلب الآن" في كارت الطوارئ، '
        'وهنوصلك بأقرب مقدم خدمة متاح فورًا.',
  ),
  FaqItem(
    question: 'إزاي أقيّم مقدم الخدمة؟',
    answer: 'بعد ما الخدمة تخلص هيجيلك إشعار تقدر تقيّم منه تجربتك.',
  ),
];
