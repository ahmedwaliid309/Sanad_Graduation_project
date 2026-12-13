/// Route names only. No imports from features -> no circular dependencies.
/// Navigate with: Navigator.of(context).pushNamed(Routes.results, arguments: filters);
abstract final class Routes {
  static const home = '/';
  static const filters = '/filters';
  static const results = '/results';
}
