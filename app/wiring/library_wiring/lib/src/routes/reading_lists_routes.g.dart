// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reading_lists_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$newReadingListRoute, $editReadingListRoute];

RouteBase get $newReadingListRoute => GoRouteData.$route(
  path: '/me/lists/new',
  name: 'reading_list_new',
  hasOverriddenOnExit: false,
  factory: $NewReadingListRoute._fromState,
);

mixin $NewReadingListRoute on GoRouteData {
  static NewReadingListRoute _fromState(GoRouterState state) =>
      const NewReadingListRoute();

  @override
  String get location => GoRouteData.$location('/me/lists/new');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $editReadingListRoute => GoRouteData.$route(
  path: '/me/lists/:id/edit',
  name: 'reading_list_edit',
  hasOverriddenOnExit: false,
  factory: $EditReadingListRoute._fromState,
);

mixin $EditReadingListRoute on GoRouteData {
  static EditReadingListRoute _fromState(GoRouterState state) =>
      EditReadingListRoute(id: state.pathParameters['id']!);

  EditReadingListRoute get _self => this as EditReadingListRoute;

  @override
  String get location =>
      GoRouteData.$location('/me/lists/${Uri.encodeComponent(_self.id)}/edit');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
