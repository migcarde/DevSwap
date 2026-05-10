enum AppRoute {
  root('/'),
  login('/login');

  final String path;
  const AppRoute(this.path);
}
