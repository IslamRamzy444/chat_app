enum AppStatus { checking, authenticated, unauthenticated }

class AppStates {
  final AppStatus status;
  const AppStates({this.status = AppStatus.checking});
}