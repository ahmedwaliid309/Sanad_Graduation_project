import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/router/routes.dart';
import 'package:sanad/core/theme/app_theme.dart';
import 'package:sanad/features/filters/presentation/filters_screen.dart';
import 'package:sanad/features/home/presentation/home_screen.dart';
import 'package:sanad/features/places/domain/filters.dart';
import 'package:sanad/features/results/presentation/results_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'سند',
      theme: appTheme,
      locale: const Locale('ar', 'EG'),
      supportedLocales: const [Locale('ar', 'EG')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      initialRoute: Routes.home,
      onGenerateRoute: (settings) {
        final Widget? page = switch (settings.name) {
          Routes.home => const HomeScreen(),
          Routes.filters => const FiltersScreen(),
          Routes.results => ResultsScreen(
              filters: settings.arguments as Filters? ?? Filters.none,
            ),
          _ => null,
        };
        if (page == null) return null;
        return MaterialPageRoute<void>(
          builder: (_) => page,
          settings: settings,
        );
      },
    );
  }
}