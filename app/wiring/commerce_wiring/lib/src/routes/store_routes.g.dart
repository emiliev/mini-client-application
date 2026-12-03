// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$storeRoute];

RouteBase get $storeRoute => GoRouteData.$route(
  path: '/store',
  name: 'store_home',
  hasOverriddenOnExit: false,
  factory: $StoreRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: 'categories/:id',
      name: 'store_category',
      hasOverriddenOnExit: false,
      factory: $StoreCategoryRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'cart',
      name: 'store_cart',
      hasOverriddenOnExit: false,
      factory: $StoreCartRoute._fromState,
    ),
  ],
);

mixin $StoreRoute on GoRouteData {
  static StoreRoute _fromState(GoRouterState state) => const StoreRoute();

  @override
  String get location => GoRouteData.$location('/store');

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

mixin $StoreCategoryRoute on GoRouteData {
  static StoreCategoryRoute _fromState(GoRouterState state) =>
      StoreCategoryRoute(id: state.pathParameters['id']!);

  StoreCategoryRoute get _self => this as StoreCategoryRoute;

  @override
  String get location => GoRouteData.$location(
    '/store/categories/${Uri.encodeComponent(_self.id)}',
  );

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

mixin $StoreCartRoute on GoRouteData {
  static StoreCartRoute _fromState(GoRouterState state) =>
      const StoreCartRoute();

  @override
  String get location => GoRouteData.$location('/store/cart');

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
