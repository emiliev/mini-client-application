// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'dart:async';

import 'package:account_wiring/src/navigators/developer_feature_flags_navigator_impl.dart';
import 'package:account_wiring/src/navigators/developer_menu_navigator_impl.dart';
import 'package:account_wiring/src/navigators/developer_network_inspector_navigator_impl.dart';
import 'package:account_wiring/src/navigators/profile_achievements_navigator_impl.dart';
import 'package:account_wiring/src/navigators/profile_avatar_picker_navigator_impl.dart';
import 'package:account_wiring/src/navigators/profile_overview_navigator_impl.dart';
import 'package:account_wiring/src/navigators/settings_accessibility_navigator_impl.dart';
import 'package:account_wiring/src/navigators/settings_language_navigator_impl.dart';
import 'package:account_wiring/src/navigators/settings_notifications_navigator_impl.dart';
import 'package:account_wiring/src/navigators/settings_privacy_navigator_impl.dart';
import 'package:account_wiring/src/routes/account_generated_routes.dart';
import 'package:app_core/app_core.dart';
import 'package:developer_network_inspector/developer_network_inspector.dart'
    as developer_network_inspector;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mc_session/mc_session.dart';
import 'package:profile_achievements/profile_achievements.dart'
    as profile_achievements;
import 'package:profile_overview/profile_overview.dart' as profile_overview;

/// Nobody is signed in: `requestSignIn` opens the sign-in screen.
class _SignedOut implements SessionReader {
  @override
  bool get isSignedIn => false;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  testWidgets(
    'T-0087-AC4 every intent of developer_feature_flags\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = DeveloperFeatureFlagsNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openRemote();
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(0, label: 'openRemote'));
      router.go('/');
      await tester.pumpAndSettle();
      navigator.openOverrides();
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(0, label: 'openOverrides'));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of developer_menu\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = DeveloperMenuNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openLatency();
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(0, label: 'openLatency'));
      router.go('/');
      await tester.pumpAndSettle();
      navigator.openFailures();
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(0, label: 'openFailures'));
      router.go('/');
      await tester.pumpAndSettle();
      navigator.openScenarios();
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(0, label: 'openScenarios'));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of developer_network_inspector\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = DeveloperNetworkInspectorNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openRequest(const developer_network_inspector.RequestId(1));
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(1, label: 'openRequest'));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of profile_achievements\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = ProfileAchievementsNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openAchievement(const profile_achievements.AchievementId(1));
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(1, label: 'openAchievement'));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of profile_avatar_picker\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = ProfileAvatarPickerNavigatorImpl(
        routerRef,
        _SignedOut(),
      );
      String at() => router.state.uri.toString();
      unawaited(navigator.requestSignIn());
      await tester.pumpAndSettle();
      expect(Uri.parse(at()).path, Uri.parse(AppLocations.signIn()).path);
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of profile_overview\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = ProfileOverviewNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openTeam(const profile_overview.TeamId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.teamsDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
      navigator.openLocation(const profile_overview.LocationId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.locationsDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
      navigator.openCreator(const profile_overview.CreatorId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.creatorsDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of settings_accessibility\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = SettingsAccessibilityNavigatorImpl(
        routerRef,
        _SignedOut(),
      );
      String at() => router.state.uri.toString();
      unawaited(navigator.requestSignIn());
      await tester.pumpAndSettle();
      expect(Uri.parse(at()).path, Uri.parse(AppLocations.signIn()).path);
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of settings_language\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = SettingsLanguageNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openEnglish();
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(0, label: 'openEnglish'));
      router.go('/');
      await tester.pumpAndSettle();
      navigator.openGerman();
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(0, label: 'openGerman'));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of settings_notifications\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = SettingsNotificationsNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openNewIssues();
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(0, label: 'openNewIssues'));
      router.go('/');
      await tester.pumpAndSettle();
      navigator.openEvents();
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(0, label: 'openEvents'));
      router.go('/');
      await tester.pumpAndSettle();
      navigator.openQuietHours();
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(0, label: 'openQuietHours'));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of settings_privacy\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = SettingsPrivacyNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openConsent();
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(0, label: 'openConsent'));
      router.go('/');
      await tester.pumpAndSettle();
      navigator.openExport();
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(0, label: 'openExport'));
      router.go('/');
      await tester.pumpAndSettle();
      navigator.openDeletion();
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(0, label: 'openDeletion'));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  test('every GeneratedLocations entry of the account group equals its typed route', () {
    expect(
      GeneratedLocations.developerFeatureFlags,
      const DeveloperFeatureFlagsRoute().location,
    );
    expect(
      GeneratedLocations.developerMenu,
      const DeveloperMenuRoute().location,
    );
    expect(
      GeneratedLocations.developerNetworkInspector,
      const DeveloperNetworkInspectorRoute().location,
    );
    expect(
      GeneratedLocations.profileAchievements,
      const ProfileAchievementsRoute().location,
    );
    expect(
      GeneratedLocations.profileAvatarPicker(520029),
      const ProfileAvatarPickerRoute(id: 520029).location,
    );
    expect(
      GeneratedLocations.profileOverview,
      const ProfileOverviewRoute().location,
    );
    expect(
      GeneratedLocations.settingsAccessibility,
      const SettingsAccessibilityRoute().location,
    );
    expect(
      GeneratedLocations.settingsLanguage,
      const SettingsLanguageRoute().location,
    );
    expect(
      GeneratedLocations.settingsNotifications,
      const SettingsNotificationsRoute().location,
    );
    expect(
      GeneratedLocations.settingsPrivacy,
      const SettingsPrivacyRoute().location,
    );
  });

  test('every route of the account group is named and absolute', () {
    final routes = accountGeneratedRoutes.whereType<GoRoute>().toList();
    expect(routes.map((r) => r.name).toList(), [
      'developer_feature_flags',
      'developer_menu',
      'developer_network_inspector',
      'profile_achievements',
      'profile_avatar_picker',
      'profile_overview',
      'settings_accessibility',
      'settings_language',
      'settings_notifications',
      'settings_privacy',
    ]);
    expect(routes.every((r) => r.path.startsWith('/')), isTrue);
  });
}
