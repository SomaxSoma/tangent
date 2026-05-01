/// Centralized route paths. Avoid hardcoding strings in widgets.
abstract final class Routes {
  static const String onboarding = '/onboarding';
  static const String home       = '/';
  static const String lesson     = '/lesson/:topicId';
  static const String review     = '/review';
  static const String checkpoint = '/checkpoint/:domainSlug';
  static const String progress   = '/progress';
  static const String settings   = '/settings';
}
