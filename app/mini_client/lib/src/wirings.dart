// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'package:account_wiring/account_wiring.dart';
import 'package:app_core/app_core.dart';
import 'package:chronicle_wiring/chronicle_wiring.dart';
import 'package:commerce_wiring/commerce_wiring.dart';
import 'package:discovery_wiring/discovery_wiring.dart';
import 'package:go_router/go_router.dart';
import 'package:library_wiring/library_wiring.dart';
import 'package:mc_di/mc_di.dart';
import 'package:publishing_wiring/publishing_wiring.dart';
import 'package:universe_wiring/universe_wiring.dart';

/// Every wiring's DI initializer (navigator implementations), in group order.
const List<McDIInitializer> wiringInitializers = [
  DiscoveryWiringDIInitializer(),
  UniverseWiringDIInitializer(),
  PublishingWiringDIInitializer(),
  ChronicleWiringDIInitializer(),
  CommerceWiringDIInitializer(),
  LibraryWiringDIInitializer(),
  AccountWiringDIInitializer(),
];

/// Every wiring's routes, in group order. `buildAppRouter` nests them under
/// home (`nestUnderHome`, T-0049).
List<RouteBase> get wiringRoutes => [
  ...discoveryRoutes,
  ...discoveryGeneratedRoutes,
  ...universeRoutes,
  ...universeGeneratedRoutes,
  ...publishingRoutes,
  ...publishingGeneratedRoutes,
  ...chronicleRoutes,
  ...chronicleGeneratedRoutes,
  ...commerceRoutes,
  ...commerceGeneratedRoutes,
  ...libraryRoutes,
  ...libraryGeneratedRoutes,
  ...accountRoutes,
  ...accountGeneratedRoutes,
];

/// Every flow `mcgen wire` generated, for the `/catalogue` debug screen
/// (T-0074): each opens from there. A flow wire could not route is
/// listed with the reason, and does not open.
const List<CatalogueEntry> catalogueEntries = [
  CatalogueEntry(module: 'discovery_explore', location: '/discovery-explore'),
  CatalogueEntry(module: 'discovery_home', location: '/discovery-home'),
  CatalogueEntry(
    module: 'discovery_recommendations',
    location: '/discovery-recommendations',
  ),
  CatalogueEntry(module: 'discovery_trending', location: '/discovery-trending'),
  CatalogueEntry(module: 'help_center', location: '/help-center'),
  CatalogueEntry(module: 'help_contact', location: '/me/help-contact'),
  CatalogueEntry(module: 'help_glossary', location: '/help-glossary'),
  CatalogueEntry(
    module: 'notifications_details',
    location: '/notifications-details/590023',
  ),
  CatalogueEntry(
    module: 'notifications_inbox',
    location: '/notifications-inbox',
  ),
  CatalogueEntry(module: 'system_status', location: '/system-status/620019'),
  CatalogueEntry(
    module: 'characters_appearances',
    location: '/characters-appearances',
  ),
  CatalogueEntry(
    module: 'characters_powers',
    location: '/characters-powers/360008',
  ),
  CatalogueEntry(
    module: 'characters_timeline',
    location: '/characters-timeline/370000',
  ),
  CatalogueEntry(
    module: 'locations_details',
    location: '/locations-details/310026',
  ),
  CatalogueEntry(module: 'locations_list', location: '/locations-list'),
  CatalogueEntry(module: 'teams_builder', location: '/me/teams-builder'),
  CatalogueEntry(module: 'teams_details', location: '/teams-details/300014'),
  CatalogueEntry(module: 'teams_list', location: '/teams-list'),
  CatalogueEntry(module: 'teams_roster', location: '/teams-roster/300051'),
  CatalogueEntry(module: 'comics_cast', location: '/comics-cast/390008'),
  CatalogueEntry(module: 'comics_credits', location: '/comics-credits/390037'),
  CatalogueEntry(
    module: 'comics_filter_picker',
    location: '/me/comics-filter-picker',
  ),
  CatalogueEntry(module: 'comics_list', location: '/comics-list'),
  CatalogueEntry(
    module: 'comics_release_calendar',
    location: '/comics-release-calendar',
  ),
  CatalogueEntry(module: 'comics_search', location: '/comics-search'),
  CatalogueEntry(
    module: 'comics_variants',
    location: '/comics-variants/390031',
  ),
  CatalogueEntry(
    module: 'creators_bibliography',
    location: '/creators-bibliography',
  ),
  CatalogueEntry(
    module: 'creators_details',
    location: '/creators-details/320059',
  ),
  CatalogueEntry(module: 'creators_list', location: '/creators-list'),
  CatalogueEntry(module: 'creators_search', location: '/creators-search'),
  CatalogueEntry(module: 'series_details', location: '/series-details/420037'),
  CatalogueEntry(module: 'series_issues', location: '/series-issues'),
  CatalogueEntry(module: 'series_list', location: '/series-list'),
  CatalogueEntry(module: 'series_progress', location: '/series-progress'),
  CatalogueEntry(module: 'series_search', location: '/series-search'),
  CatalogueEntry(module: 'stories_arcs', location: '/stories-arcs'),
  CatalogueEntry(
    module: 'stories_details',
    location: '/stories-details/430027',
  ),
  CatalogueEntry(module: 'stories_list', location: '/stories-list'),
  CatalogueEntry(module: 'stories_search', location: '/stories-search'),
  CatalogueEntry(module: 'events_chronology', location: '/events-chronology'),
  CatalogueEntry(module: 'events_details', location: '/events-details/340006'),
  CatalogueEntry(module: 'events_list', location: '/events-list'),
  CatalogueEntry(
    module: 'events_participants',
    location: '/events-participants/340039',
  ),
  CatalogueEntry(module: 'events_search', location: '/events-search'),
  CatalogueEntry(module: 'news_article', location: '/news-article/450054'),
  CatalogueEntry(module: 'news_feed', location: '/news-feed'),
  CatalogueEntry(module: 'community_comments', location: '/community-comments'),
  CatalogueEntry(
    module: 'community_leaderboard',
    location: '/community-leaderboard',
  ),
  CatalogueEntry(
    module: 'community_review_compose',
    location: '/me/community-review-compose',
  ),
  CatalogueEntry(module: 'community_reviews', location: '/community-reviews'),
  CatalogueEntry(module: 'store_catalog', location: '/store-catalog'),
  CatalogueEntry(module: 'store_checkout', location: '/me/store-checkout'),
  CatalogueEntry(
    module: 'store_order_details',
    location: '/store-order-details/550008',
  ),
  CatalogueEntry(module: 'store_orders', location: '/store-orders'),
  CatalogueEntry(
    module: 'store_product_details',
    location: '/store-product-details/540018',
  ),
  CatalogueEntry(module: 'store_promotions', location: '/store-promotions'),
  CatalogueEntry(
    module: 'insights_reading_stats',
    location: '/insights-reading-stats',
  ),
  CatalogueEntry(
    module: 'library_collection_stats',
    location: '/library-collection-stats',
  ),
  CatalogueEntry(
    module: 'library_collections',
    location: '/library-collections',
  ),
  CatalogueEntry(module: 'library_favourites', location: '/library-favourites'),
  CatalogueEntry(module: 'library_history', location: '/library-history'),
  CatalogueEntry(
    module: 'library_reading_lists',
    location: '/library-reading-lists',
  ),
  CatalogueEntry(module: 'offline_downloads', location: '/offline-downloads'),
  CatalogueEntry(
    module: 'developer_feature_flags',
    location: '/developer-feature-flags',
  ),
  CatalogueEntry(module: 'developer_menu', location: '/developer-menu'),
  CatalogueEntry(
    module: 'developer_network_inspector',
    location: '/developer-network-inspector',
  ),
  CatalogueEntry(
    module: 'profile_achievements',
    location: '/profile-achievements',
  ),
  CatalogueEntry(
    module: 'profile_avatar_picker',
    location: '/profile-avatar-picker/520029',
  ),
  CatalogueEntry(module: 'profile_overview', location: '/profile-overview'),
  CatalogueEntry(
    module: 'settings_accessibility',
    location: '/settings-accessibility',
  ),
  CatalogueEntry(module: 'settings_language', location: '/settings-language'),
  CatalogueEntry(
    module: 'settings_notifications',
    location: '/settings-notifications',
  ),
  CatalogueEntry(module: 'settings_privacy', location: '/settings-privacy'),
];
