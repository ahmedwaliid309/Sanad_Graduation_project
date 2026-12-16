/// Route names only. No imports from features -> no circular dependencies.
/// Navigate with: Navigator.of(context).pushNamed(Routes.results, arguments: filters);
abstract final class Routes {
  static const home = '/';
  static const filters = '/filters';
  static const results = '/results';
  static const providerDetails = '/provider';
  static const booking = '/booking';
  static const orderConfirmed = '/order-confirmed';
  static const trackOrder = '/track-order';
  static const notifications = '/notifications';
  static const account = '/account';
  static const editProfile = '/account/edit';
  static const favorites = '/favorites';
  static const settings = '/settings';
  static const help = '/help';
}
