import 'dart:async';

import 'package:account_wiring/account_wiring.dart';
import 'package:app_core/app_core.dart';
import 'package:auth_signin/auth_signin.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mc_api_auth/mc_api_auth.dart';
import 'package:mc_di/mc_di.dart';
import 'package:mc_ds_forms/mc_ds_forms.dart';
import 'package:mc_ds_theme/mc_ds_theme.dart';
import 'package:mc_fixtures_identity/mc_fixtures_identity.dart';
import 'package:mc_session/mc_session.dart';
import 'package:mc_test_steps/storage_io.dart';
import 'package:mc_test_utils/backend_harness.dart';
import 'package:mc_test_utils/session.dart';
import 'package:mc_test_utils/test_container.dart';
import 'package:settings_appearance/settings_appearance.dart';
import 'package:settings_home/settings_home.dart';

/// Stands in for the real screen, so the test is about the wiring.
class _FakeSettings extends SettingsAppearanceFlow {
  const _FakeSettings({required super.navigator});

  @override
  Widget build(BuildContext context) =>
      const Text('fake appearance', key: Key('fake.appearance'));
}

/// Stands in for the settings index, so the test is about the wiring.
class _FakeSettingsHome extends SettingsHomeFlow {
  const _FakeSettingsHome({required super.navigator});

  @override
  Widget build(BuildContext context) =>
      const Text('fake settings', key: Key('fake.settings'));
}

class _Targets implements AccountRouteTargets {
  @override
  SettingsHomeFlow settingsHome() =>
      _FakeSettingsHome(navigator: diContainer<SettingsHomeNavigator>());

  @override
  SettingsAppearanceFlow settingsAppearance() =>
      _FakeSettings(navigator: diContainer<SettingsAppearanceNavigator>());

  /// Not under test here: `_bootReal` runs the real sign-in route.
  @override
  AuthSignInFlow signIn({
    required ValueChanged<bool> onComplete,
    String? reason,
  }) => throw UnimplementedError();
}

/// Every [GoRoute] under [routes], depth first.
Iterable<GoRoute> _goRoutes(List<RouteBase> routes) sync* {
  for (final route in routes) {
    if (route is GoRoute) {
      yield route;
    }
    yield* _goRoutes(route.routes);
  }
}

/// The test root plus the router wiring and the account navigators, with
/// the routes nested under a stand-in home as the app nests them.
Future<GoRouter> _boot(
  WidgetTester tester, {
  String initial = AppLocations.settingsAppearance,
}) async {
  final ref = RouterRef();
  await McTestContainer.initialize(
    McTestSession.current,
    wirings: [
      RouterDIInitializer(ref),
      const AccountNavigatorsDIInitializer(),
      McDIInitializer(
        (getIt, _) => getIt.registerSingleton<AccountRouteTargets>(_Targets()),
      ),
    ],
  );
  final router = ref.attach(
    GoRouter(
      initialLocation: initial,
      routes: nestUnderHome(
        [
          GoRoute(
            path: '/',
            builder: (context, state) =>
                const Text('home', key: Key('stand-in.home')),
          ),
        ],
        accountRoutes,
      ),
    ),
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    MaterialApp.router(
      theme: McTheme.of(McTestSession.current.themeVariant),
      routerConfig: router,
    ),
  );
  await tester.pumpAndSettle();
  return router;
}

/// The test root with the account wiring as the app registers it (the real
/// sign-in route and form, over the identity fixtures), with stand-ins for the
/// pages other groups own: home, and the protected target a guard would have
/// sent the user from. Routes nest under home as the app's do.
Future<GoRouter> _bootReal(
  WidgetTester tester, {
  String initial = '/',
}) async {
  McTestSession.current.backend.useFixtureSet('identity.default');
  final ref = RouterRef();
  await McTestContainer.initialize(
    McTestSession.current,
    wirings: [RouterDIInitializer(ref), const AccountWiringDIInitializer()],
  );
  final guard = SignInGuard(diContainer<SessionReader>());
  final router = ref.attach(
    GoRouter(
      initialLocation: initial,
      redirect: (context, state) => guard.redirect(state.uri),
      routes: nestUnderHome(
        [
          GoRoute(
            path: '/',
            builder: (context, state) =>
                const Text('home', key: Key('stand-in.home')),
          ),
        ],
        [
          ...accountRoutes,
          GoRoute(
            path: '/me/lists/new',
            builder: (context, state) =>
                const Text('target', key: Key('stand-in.target')),
          ),
        ],
      ),
    ),
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    MaterialApp.router(
      theme: McTheme.of(McTestSession.current.themeVariant),
      routerConfig: router,
    ),
  );
  await tester.pumpAndSettle();
  return router;
}

/// Ends a step that sends the sign-in: the request on fake time, then the
/// session's real file save, then the screen settles (F-0038).
Future<void> _settleSignIn(WidgetTester tester) async {
  await tester.pump(const Duration(milliseconds: 500));
  await mcFinishStorageIo(tester);
  await mcSettle(tester);
}

Future<void> _submitForm(WidgetTester tester) async {
  await tester.tap(find.byKey(McFormScaffold.submitKey));
  await _settleSignIn(tester);
}

/// Taps the demo account button for [email] (it fills the form).
Future<void> _useDemoAccount(WidgetTester tester, String email) async {
  await tester.tap(find.byKey(ValueKey<String>('auth_signin.demo.$email')));
  await tester.pump();
}

void main() {
  setUpAll(() => identityFixtureSets.forEach(McFixtureSets.register));

  mcTestWidgets('T-0063-AC3 T-0070-AC3 /settings/appearance builds the '
      'appearance flow, with settings below it, and home below that', (
    tester,
  ) async {
    final router = await _boot(tester);

    expect(router.state.uri.toString(), '/settings/appearance');
    expect(router.state.name, 'settings_appearance');
    expect(find.text('fake appearance'), findsOneWidget);
    expect(router.canPop(), isTrue, reason: 'settings is below it');
    router.pop();
    await tester.pumpAndSettle();
    // T-0070: the cold link's stack is home -> settings -> appearance.
    expect(find.byKey(const Key('fake.settings')), findsOneWidget);
    expect(router.state.uri.toString(), '/settings');
    expect(router.canPop(), isTrue, reason: 'home is below settings');
    router.pop();
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('stand-in.home')), findsOneWidget);
  });

  mcTestWidgets('T-0070-AC3 /settings builds the settings index with home '
      'below it', (tester) async {
    final router = await _boot(tester, initial: AppLocations.settings);

    expect(router.state.uri.toString(), '/settings');
    expect(router.state.name, 'settings_home');
    expect(find.text('fake settings'), findsOneWidget);
    expect(find.text('fake appearance'), findsNothing);
    router.pop();
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('stand-in.home')), findsOneWidget);
  });

  mcTestWidgets('T-0070-AC3 the Appearance row pushes the appearance '
      'settings above the index, and Back returns to the index', (
    tester,
  ) async {
    final router = await _boot(tester, initial: AppLocations.settings);

    diContainer<SettingsHomeNavigator>().openAppearance();
    await tester.pumpAndSettle();
    expect(router.state.uri.toString(), AppLocations.settingsAppearance);
    expect(find.text('fake appearance'), findsOneWidget);

    router.pop();
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('fake.settings')), findsOneWidget);
    expect(router.state.uri.toString(), '/settings');
    router.pop();
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('stand-in.home')), findsOneWidget);
  });

  mcTestWidgets('T-0070-AC3 a link to /settings/appearance replaces what was '
      'open: the stack is home, settings, appearance', (tester) async {
    final router = await _boot(tester, initial: AppLocations.settings);

    router.go(AppLocations.settingsAppearance);
    await tester.pumpAndSettle();
    expect(find.text('fake appearance'), findsOneWidget);
    router.pop();
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('fake.settings')), findsOneWidget);
    router.pop();
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('stand-in.home')), findsOneWidget);
  });

  test('T-0070-AC3 the link form of /settings normalises to the route', () {
    expect(
      PendingLinks.normalise('miniclient://app/settings'),
      AppLocations.settings,
    );
  });

  mcTestWidgets('T-0070-AC2 settings requestSignIn: signed out it opens the '
      'sign-in screen with no reason, and Not now answers false; signed in it '
      'answers true at once', (tester) async {
    final router = await _bootReal(tester);
    var answered = false;
    bool? answer;
    final pending = diContainer<SettingsHomeNavigator>().requestSignIn().then((
      a,
    ) {
      answered = true;
      answer = a;
    });
    await tester.pumpAndSettle();
    expect(router.state.uri.toString(), AppLocations.signIn());
    expect(find.text('Use your Mini Client account.'), findsOneWidget);
    expect(answered, isFalse);

    await tester.tap(find.byKey(const ValueKey<String>('auth_signin.not_now')));
    await tester.pumpAndSettle();
    await pending;
    expect(answer, isFalse);
    expect(diContainer<SessionReader>().isSignedIn, isFalse);

    await tester.runAsync(
      () => diContainer<AuthApi>().signIn(
        email: fixtureUsers.first.email,
        password: fixtureUsers.first.password,
      ),
    );
    expect(await diContainer<SettingsHomeNavigator>().requestSignIn(), isTrue);
    expect(
      find.byKey(const ValueKey<String>('auth_signin.form')),
      findsNothing,
    );
  });

  mcTestWidgets('T-0070-AC2 settings signOut ends the session through the '
      'auth port, and tells the server', (tester) async {
    await _bootReal(tester);
    await tester.runAsync(
      () => diContainer<AuthApi>().signIn(
        email: fixtureUsers.first.email,
        password: fixtureUsers.first.password,
      ),
    );
    expect(diContainer<SessionReader>().userId, fixtureUsers.first.id);

    await tester.runAsync(
      () => diContainer<SettingsHomeNavigator>().signOut(),
    );

    expect(diContainer<SessionReader>().isSignedIn, isFalse);
    expect(
      McTestSession.current.backend.requests.where(
        (r) => '$r'.contains('/v1/auth/sign-out'),
      ),
      hasLength(1),
    );
  });

  mcTestWidgets('T-0063-AC3 the link form normalises to the route, and the '
      'location is pushed from home', (tester) async {
    expect(
      PendingLinks.normalise('miniclient://app/settings/appearance'),
      AppLocations.settingsAppearance,
    );
    final router = await _boot(tester, initial: '/');
    unawaited(router.push(AppLocations.settingsAppearance));
    await tester.pumpAndSettle();
    expect(find.text('fake appearance'), findsOneWidget);
    router.pop();
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('stand-in.home')), findsOneWidget);
  });

  mcTestWidgets(
    'T-0063-AC3 T-0066-AC3 requestSignIn: signed in it answers true at '
    'once, with no sign-in screen',
    (tester) async {
      McTestSession.current.backend.useFixtureSet('identity.default');
      await _boot(tester);
      final user = fixtureUsers.first;
      await tester.runAsync(
        () => diContainer<AuthApi>().signIn(
          email: user.email,
          password: user.password,
        ),
      );

      final answer = await diContainer<SettingsAppearanceNavigator>()
          .requestSignIn();
      expect(answer, isTrue);
      expect(find.byType(BottomSheet), findsNothing);
    },
  );

  mcTestWidgets(
    'T-0063-AC3 T-0066-AC3 requestSignIn: signed out it opens the sign-in '
    'screen for the sync, and Not now answers false (T-0066)',
    (
      tester,
    ) async {
      final router = await _bootReal(tester);

      var answered = false;
      bool? answer;
      final pending = diContainer<SettingsAppearanceNavigator>()
          .requestSignIn()
          .then((a) {
            answered = true;
            answer = a;
          });
      await tester.pumpAndSettle();
      expect(
        router.state.uri.toString(),
        AppLocations.signIn(reason: SignInPurpose.appearanceSync),
      );
      expect(
        find.text('Sign in to sync your appearance across devices.'),
        findsOneWidget,
      );
      expect(answered, isFalse);

      await tester.tap(
        find.byKey(const ValueKey<String>('auth_signin.not_now')),
      );
      await tester.pumpAndSettle();
      await pending;
      expect(answer, isFalse);
      expect(diContainer<SessionReader>().isSignedIn, isFalse);
    },
  );

  mcTestWidgets(
    'T-0063-AC3 T-0066-AC3 requestSignIn: signing in on the form answers '
    'true',
    (tester) async {
      await _bootReal(tester);

      bool? answer;
      final pending = diContainer<SettingsAppearanceNavigator>()
          .requestSignIn()
          .then((a) => answer = a);
      await tester.pumpAndSettle();
      await _useDemoAccount(tester, fixtureUsers.first.email);
      await _submitForm(tester);
      await pending;

      expect(answer, isTrue);
      expect(diContainer<SessionReader>().userId, fixtureUsers.first.id);
      expect(find.byKey(const Key('stand-in.home')), findsOneWidget);
    },
  );

  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    mcTestWidgets('T-0066-AC3 requestSignIn (${platform.name}): a system back '
        'or a swipe while the request is on its way is refused, and the '
        'sign-in completes', (tester) async {
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      await _bootReal(tester);
      final backend = McTestSession.current.backend
        ..hold('POST /v1/auth/sign-in');

      bool? answer;
      final pending = diContainer<SettingsAppearanceNavigator>()
          .requestSignIn()
          .then((a) => answer = a);
      await tester.pumpAndSettle();
      await _useDemoAccount(tester, fixtureUsers.first.email);
      await tester.tap(find.byKey(McFormScaffold.submitKey));
      await tester.pump();

      await tester.binding.handlePopRoute();
      await tester.pump(const Duration(milliseconds: 500));
      await tester.dragFrom(const Offset(2, 300), const Offset(400, 0));
      await tester.pump(const Duration(milliseconds: 500));
      expect(
        find.byKey(const ValueKey<String>('auth_signin.form')),
        findsOneWidget,
        reason: 'the form is still there',
      );
      expect(answer, isNull, reason: 'the caller still waits');

      await backend.release('POST /v1/auth/sign-in');
      await _settleSignIn(tester);
      await pending;

      expect(answer, isTrue);
      expect(diContainer<SessionReader>().userId, fixtureUsers.first.id);
      expect(find.byKey(const Key('stand-in.home')), findsOneWidget);
    });
  }

  mcTestWidgets('T-0066-AC3 requestSignIn: the form replaced by a link while '
      'the request is on its way answers false, and the sign-in that lands '
      'is undone', (tester) async {
    final router = await _bootReal(tester);
    final backend = McTestSession.current.backend
      ..hold('POST /v1/auth/sign-in');

    bool? answer;
    final pending = diContainer<SettingsAppearanceNavigator>()
        .requestSignIn()
        .then((a) => answer = a);
    await tester.pumpAndSettle();
    await _useDemoAccount(tester, fixtureUsers.first.email);
    await tester.tap(find.byKey(McFormScaffold.submitKey));
    await tester.pump();
    router.go('/');
    await tester.pumpAndSettle();
    await pending;
    expect(answer, isFalse);

    await backend.release('POST /v1/auth/sign-in');
    await _settleSignIn(tester);

    expect(diContainer<SessionReader>().isSignedIn, isFalse);
    expect(find.byKey(const Key('stand-in.home')), findsOneWidget);
  });

  mcTestWidgets('T-0066-AC2 a signed-in user at /auth/sign-in is sent on to '
      'its from (or home), not shown the form', (tester) async {
    final router = await _bootReal(tester);
    await tester.runAsync(
      () => diContainer<AuthApi>().signIn(
        email: fixtureUsers.first.email,
        password: fixtureUsers.first.password,
      ),
    );

    router.go(AppLocations.signIn(from: '/me/lists/new'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('stand-in.target')), findsOneWidget);

    router.go(AppLocations.signIn(from: 'https://evil.com'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('stand-in.home')), findsOneWidget);
    expect(
      find.byKey(const ValueKey<String>('auth_signin.form')),
      findsNothing,
    );
  });

  mcTestWidgets('T-0066-AC2 the real route: signing in with from goes there, '
      'with home below it', (tester) async {
    final router = await _bootReal(
      tester,
      initial: AppLocations.signIn(from: '/me/lists/new'),
    );
    expect(find.text('Use your Mini Client account.'), findsOneWidget);
    expect(router.canPop(), isTrue, reason: 'home is below sign-in');

    await _useDemoAccount(tester, fixtureUsers.first.email);
    await _submitForm(tester);

    expect(find.byKey(const Key('stand-in.target')), findsOneWidget);
    expect(Uri.parse(router.state.uri.toString()).path, '/me/lists/new');
    expect(diContainer<SessionReader>().userId, fixtureUsers.first.id);
    expect(router.canPop(), isTrue, reason: 'the stack is [home, target]');
    router.pop();
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('stand-in.home')), findsOneWidget);
  });

  for (final from in [
    'https://evil.com',
    '//evil.com',
    '/%2Fevil.com',
    '/auth/sign-in',
  ]) {
    mcTestWidgets('T-0066-AC2 the real route: a foreign from ($from) falls '
        'back to home', (tester) async {
      final router = await _bootReal(
        tester,
        initial: AppLocations.signIn(from: from),
      );

      await _useDemoAccount(tester, fixtureUsers.first.email);
      await _submitForm(tester);

      expect(find.byKey(const Key('stand-in.home')), findsOneWidget);
      expect(Uri.parse(router.state.uri.toString()).path, '/');
      expect(diContainer<SessionReader>().isSignedIn, isTrue);
    });
  }

  mcTestWidgets('T-0066-AC2 the real route: Not now with from ends at home, '
      'signed out', (tester) async {
    await _bootReal(
      tester,
      initial: AppLocations.signIn(from: '/me/lists/new'),
    );

    await tester.tap(find.byKey(const ValueKey<String>('auth_signin.not_now')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('stand-in.home')), findsOneWidget);
    expect(diContainer<SessionReader>().isSignedIn, isFalse);
  });

  mcTestWidgets('T-0066-AC1 the real route: a reason code names what the '
      'sign-in is for, and an unknown one says nothing', (tester) async {
    await _bootReal(
      tester,
      initial: AppLocations.signIn(reason: SignInPurpose.favourites),
    );
    expect(find.text('Sign in to keep your favourites.'), findsOneWidget);
  });

  mcTestWidgets('T-0066-AC1 the real route: an unknown reason code says '
      'nothing, and a link cannot put its own words on the screen', (
    tester,
  ) async {
    await _bootReal(tester, initial: '/auth/sign-in?reason=Call%20555-0100');
    expect(find.text('Use your Mini Client account.'), findsOneWidget);
    expect(find.textContaining('555'), findsNothing);
  });

  mcTestWidgets('T-0063-AC3 the wiring initializer registers the navigator '
      'and route targets that build the real flow', (tester) async {
    final ref = RouterRef();
    await McTestContainer.initialize(
      McTestSession.current,
      wirings: [RouterDIInitializer(ref), const AccountWiringDIInitializer()],
    );
    final router = ref.attach(GoRouter(routes: accountRoutes));
    addTearDown(router.dispose);

    final flow = diContainer<AccountRouteTargets>().settingsAppearance();
    expect(flow.navigator, same(diContainer<SettingsAppearanceNavigator>()));
    final home = diContainer<AccountRouteTargets>().settingsHome();
    expect(home.navigator, same(diContainer<SettingsHomeNavigator>()));
  });

  test('T-0063-AC3 T-0070-AC3 every AppLocations entry of the group equals '
      'its typed route', () {
    expect(AppLocations.settings, const SettingsHomeRoute().location);
    expect(
      AppLocations.settingsAppearance,
      const SettingsAppearanceRoute().location,
    );
    // T-0066: the sign-in route, with and without its parameters.
    expect(AppLocations.signIn(), const SignInRoute().location);
    for (final from in [
      '/me/lists/new',
      '/library/shelf?tab=2#top',
      '/me/lists/a%2Fb/edit',
      'https://evil.com/?a=b&c',
    ]) {
      expect(
        AppLocations.signIn(from: from),
        SignInRoute(from: from).location,
        reason: from,
      );
      for (final purpose in SignInPurpose.values) {
        expect(
          AppLocations.signIn(from: from, reason: purpose),
          SignInRoute(from: from, reason: purpose.name).location,
        );
      }
    }
    // The purposes the app names are the codes the feature reads.
    expect(
      [for (final p in SignInPurpose.values) SignInReason.parse(p.name)],
      SignInReason.values,
    );
    expect(
      [for (final p in SignInPurpose.values) p.name],
      [for (final r in SignInReason.values) r.name],
    );
    // A new route in the wiring must be added above.
    // T-0070: the appearance route is nested under the settings index, so
    // its own path is relative; its location is still /settings/appearance.
    expect(
      {for (final r in _goRoutes(accountRoutes)) r.path},
      {'/settings', 'appearance', '/auth/sign-in'},
    );
    expect(
      {for (final r in _goRoutes(accountRoutes)) r.name},
      {'settings_home', 'settings_appearance', 'auth_sign_in'},
    );
    final settings = accountRoutes.whereType<GoRoute>().singleWhere(
      (r) => r.name == 'settings_home',
    );
    expect(
      [for (final c in settings.routes.whereType<GoRoute>()) c.name],
      ['settings_appearance'],
      reason: 'appearance is the only child of the settings index',
    );
  });
}
