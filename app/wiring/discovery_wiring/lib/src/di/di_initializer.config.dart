// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:app_core/app_core.dart' as _i130;
import 'package:discovery_explore/discovery_explore.dart' as _i103;
import 'package:discovery_home/discovery_home.dart' as _i327;
import 'package:discovery_recommendations/discovery_recommendations.dart'
    as _i123;
import 'package:discovery_search/discovery_search.dart' as _i342;
import 'package:discovery_trending/discovery_trending.dart' as _i871;
import 'package:discovery_wiring/src/navigators/discovery_explore_navigator_impl.dart'
    as _i24;
import 'package:discovery_wiring/src/navigators/discovery_home_navigator_impl.dart'
    as _i44;
import 'package:discovery_wiring/src/navigators/discovery_recommendations_navigator_impl.dart'
    as _i213;
import 'package:discovery_wiring/src/navigators/discovery_search_navigator_impl.dart'
    as _i146;
import 'package:discovery_wiring/src/navigators/discovery_trending_navigator_impl.dart'
    as _i364;
import 'package:discovery_wiring/src/navigators/help_center_navigator_impl.dart'
    as _i545;
import 'package:discovery_wiring/src/navigators/help_contact_navigator_impl.dart'
    as _i232;
import 'package:discovery_wiring/src/navigators/help_glossary_navigator_impl.dart'
    as _i1031;
import 'package:discovery_wiring/src/navigators/notifications_details_navigator_impl.dart'
    as _i244;
import 'package:discovery_wiring/src/navigators/notifications_inbox_navigator_impl.dart'
    as _i641;
import 'package:discovery_wiring/src/navigators/system_status_navigator_impl.dart'
    as _i37;
import 'package:get_it/get_it.dart' as _i174;
import 'package:help_center/help_center.dart' as _i1002;
import 'package:help_contact/help_contact.dart' as _i481;
import 'package:help_glossary/help_glossary.dart' as _i441;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mc_session/mc_session.dart' as _i884;
import 'package:notifications_details/notifications_details.dart' as _i227;
import 'package:notifications_inbox/notifications_inbox.dart' as _i841;
import 'package:system_status/system_status.dart' as _i382;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i342.DiscoverySearchNavigator>(
      () => _i146.DiscoverySearchNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i871.DiscoveryTrendingNavigator>(
      () => _i364.DiscoveryTrendingNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i481.HelpContactNavigator>(
      () => _i232.HelpContactNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i123.DiscoveryRecommendationsNavigator>(
      () => _i213.DiscoveryRecommendationsNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i1002.HelpCenterNavigator>(
      () => _i545.HelpCenterNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i327.DiscoveryHomeNavigator>(
      () => _i44.DiscoveryHomeNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i441.HelpGlossaryNavigator>(
      () => _i1031.HelpGlossaryNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i103.DiscoveryExploreNavigator>(
      () => _i24.DiscoveryExploreNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i227.NotificationsDetailsNavigator>(
      () => _i244.NotificationsDetailsNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i382.SystemStatusNavigator>(
      () => _i37.SystemStatusNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i841.NotificationsInboxNavigator>(
      () => _i641.NotificationsInboxNavigatorImpl(gh<_i130.RouterRef>()),
    );
    return this;
  }
}
