import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/router/routes.dart';
import 'package:sanad/core/theme/app_theme.dart';
import 'package:sanad/features/account/data/profile_store.dart';
import 'package:sanad/features/account/domain/user_profile.dart';
import 'package:sanad/features/account/presentation/account_screen.dart';
import 'package:sanad/features/account/presentation/edit_profile_screen.dart';
import 'package:sanad/features/booking/domain/booking_request.dart';
import 'package:sanad/features/booking/presentation/booking_screen.dart';
import 'package:sanad/features/favorites/presentation/favorites_screen.dart';
import 'package:sanad/features/filters/presentation/filters_screen.dart';
import 'package:sanad/features/help/presentation/help_screen.dart';
import 'package:sanad/features/home/presentation/home_screen.dart';
import 'package:sanad/features/notifications/presentation/notifications_screen.dart';
import 'package:sanad/features/order_confirmed/presentation/order_confirmed_screen.dart';
import 'package:sanad/features/places/domain/filters.dart';
import 'package:sanad/features/places/domain/place.dart';
import 'package:sanad/features/provider_details/presentation/provider_details_screen.dart';
import 'package:sanad/features/results/presentation/results_screen.dart';
import 'package:sanad/features/settings/presentation/settings_screen.dart';
import 'package:sanad/features/track_order/presentation/track_order_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ProfileStore.instance.load(); // saved name / phone / area
  runApp(const MyApp());
}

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
      onGenerateRoute: _onGenerateRoute,
    );
  }
}

/// The ONLY place that maps a route name to a screen.
/// A screen opened with the wrong/missing arguments returns null (unknown
/// route) instead of crashing with a cast error.
Route<dynamic>? _onGenerateRoute(RouteSettings settings) {
  final args = settings.arguments;
  final Widget? page = switch (settings.name) {
    Routes.home => const HomeScreen(),
    Routes.filters => const FiltersScreen(),
    Routes.results => ResultsScreen(
      filters: args is Filters ? args : Filters.none,
    ),
    Routes.providerDetails =>
      args is Place ? ProviderDetailsScreen(place: args) : null,
    Routes.booking => args is Place ? BookingScreen(place: args) : null,
    Routes.orderConfirmed =>
      args is BookingRequest ? OrderConfirmedScreen(request: args) : null,
    Routes.trackOrder =>
      args is BookingRequest ? TrackOrderScreen(request: args) : null,
    Routes.notifications => const NotificationsScreen(),
    Routes.account => const AccountScreen(),
    Routes.editProfile =>
      args is UserProfile ? EditProfileScreen(profile: args) : null,
    Routes.favorites => const FavoritesScreen(),
    Routes.settings => const SettingsScreen(),
    Routes.help => const HelpScreen(),
    _ => null,
  };
  if (page == null) return null;
  // Object? so a screen can pop with a result (e.g. EditProfile -> UserProfile).
  return MaterialPageRoute<Object?>(builder: (_) => page, settings: settings);
}
