// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'package:app_core/src/router/flow_results.dart';
import 'package:go_router/go_router.dart';

/// Typed locations of the flows `mcgen wire` generated (plan 01 §4.2,
/// T-0074), for navigation across groups and for the catalogue. Each equals
/// its typed route's `location`, which the generated group's
/// `test/routes_test.dart` checks. The hand-written groups' locations are
/// `AppLocations`.
abstract final class GeneratedLocations {
  /// discovery_explore's flow, in discovery_wiring.
  static const String discoveryExplore = '/discovery-explore';

  /// discovery_home's flow, in discovery_wiring.
  static const String discoveryHome = '/discovery-home';

  /// discovery_recommendations's flow, in discovery_wiring.
  static const String discoveryRecommendations = '/discovery-recommendations';

  /// discovery_trending's flow, in discovery_wiring.
  static const String discoveryTrending = '/discovery-trending';

  /// help_center's flow, in discovery_wiring.
  static String helpCenter([String? query]) => Uri(
    path: '/help-center',
    queryParameters: query == null ? null : {'q': query},
  ).toString();

  /// help_contact's flow, in discovery_wiring.
  static const String helpContact = '/me/help-contact';

  /// help_glossary's flow, in discovery_wiring.
  static const String helpGlossary = '/help-glossary';

  /// notifications_details's flow, in discovery_wiring.
  static String notificationsDetails(int id) => '/notifications-details/$id';

  /// notifications_inbox's flow, in discovery_wiring.
  static const String notificationsInbox = '/notifications-inbox';

  /// system_status's flow, in discovery_wiring.
  static String systemStatus(int id) => '/system-status/$id';

  /// characters_appearances's flow, in universe_wiring.
  static const String charactersAppearances = '/characters-appearances';

  /// characters_powers's flow, in universe_wiring.
  static String charactersPowers(int id) => '/characters-powers/$id';

  /// characters_timeline's flow, in universe_wiring.
  static String charactersTimeline(int id) => '/characters-timeline/$id';

  /// locations_details's flow, in universe_wiring.
  static String locationsDetails(int id) => '/locations-details/$id';

  /// locations_list's flow, in universe_wiring.
  static const String locationsList = '/locations-list';

  /// teams_builder's flow, in universe_wiring.
  static const String teamsBuilder = '/me/teams-builder';

  /// teams_details's flow, in universe_wiring.
  static String teamsDetails(int id) => '/teams-details/$id';

  /// teams_list's flow, in universe_wiring.
  static const String teamsList = '/teams-list';

  /// teams_roster's flow, in universe_wiring.
  static String teamsRoster(int id) => '/teams-roster/$id';

  /// comics_cast's flow, in publishing_wiring.
  static String comicsCast(int id) => '/comics-cast/$id';

  /// comics_credits's flow, in publishing_wiring.
  static String comicsCredits(int id) => '/comics-credits/$id';

  /// comics_filter_picker's flow, in publishing_wiring.
  static const String comicsFilterPicker = '/me/comics-filter-picker';

  /// comics_list's flow, in publishing_wiring.
  static const String comicsList = '/comics-list';

  /// comics_release_calendar's flow, in publishing_wiring.
  static const String comicsReleaseCalendar = '/comics-release-calendar';

  /// comics_search's flow, in publishing_wiring.
  static String comicsSearch([String? query]) => Uri(
    path: '/comics-search',
    queryParameters: query == null ? null : {'q': query},
  ).toString();

  /// comics_variants's flow, in publishing_wiring.
  static String comicsVariants(int id) => '/comics-variants/$id';

  /// creators_bibliography's flow, in publishing_wiring.
  static const String creatorsBibliography = '/creators-bibliography';

  /// creators_details's flow, in publishing_wiring.
  static String creatorsDetails(int id) => '/creators-details/$id';

  /// creators_list's flow, in publishing_wiring.
  static const String creatorsList = '/creators-list';

  /// creators_search's flow, in publishing_wiring.
  static String creatorsSearch([String? query]) => Uri(
    path: '/creators-search',
    queryParameters: query == null ? null : {'q': query},
  ).toString();

  /// series_details's flow, in publishing_wiring.
  static String seriesDetails(int id) => '/series-details/$id';

  /// series_issues's flow, in publishing_wiring.
  static const String seriesIssues = '/series-issues';

  /// series_list's flow, in publishing_wiring.
  static const String seriesList = '/series-list';

  /// series_progress's flow, in publishing_wiring.
  static const String seriesProgress = '/series-progress';

  /// series_search's flow, in publishing_wiring.
  static String seriesSearch([String? query]) => Uri(
    path: '/series-search',
    queryParameters: query == null ? null : {'q': query},
  ).toString();

  /// stories_arcs's flow, in publishing_wiring.
  static const String storiesArcs = '/stories-arcs';

  /// stories_details's flow, in publishing_wiring.
  static String storiesDetails(int id) => '/stories-details/$id';

  /// stories_list's flow, in publishing_wiring.
  static const String storiesList = '/stories-list';

  /// stories_search's flow, in publishing_wiring.
  static String storiesSearch([String? query]) => Uri(
    path: '/stories-search',
    queryParameters: query == null ? null : {'q': query},
  ).toString();

  /// events_chronology's flow, in chronicle_wiring.
  static const String eventsChronology = '/events-chronology';

  /// events_details's flow, in chronicle_wiring.
  static String eventsDetails(int id) => '/events-details/$id';

  /// events_list's flow, in chronicle_wiring.
  static const String eventsList = '/events-list';

  /// events_participants's flow, in chronicle_wiring.
  static String eventsParticipants(int id) => '/events-participants/$id';

  /// events_search's flow, in chronicle_wiring.
  static String eventsSearch([String? query]) => Uri(
    path: '/events-search',
    queryParameters: query == null ? null : {'q': query},
  ).toString();

  /// news_article's flow, in chronicle_wiring.
  static String newsArticle(int id) => '/news-article/$id';

  /// news_feed's flow, in chronicle_wiring.
  static const String newsFeed = '/news-feed';

  /// community_comments's flow, in commerce_wiring.
  static const String communityComments = '/community-comments';

  /// community_leaderboard's flow, in commerce_wiring.
  static const String communityLeaderboard = '/community-leaderboard';

  /// community_review_compose's flow, in commerce_wiring.
  static const String communityReviewCompose = '/me/community-review-compose';

  /// community_reviews's flow, in commerce_wiring.
  static const String communityReviews = '/community-reviews';

  /// store_catalog's flow, in commerce_wiring.
  static const String storeCatalog = '/store-catalog';

  /// store_checkout's flow, in commerce_wiring.
  static const String storeCheckout = '/me/store-checkout';

  /// store_order_details's flow, in commerce_wiring.
  static String storeOrderDetails(int id) => '/store-order-details/$id';

  /// store_orders's flow, in commerce_wiring.
  static const String storeOrders = '/store-orders';

  /// store_product_details's flow, in commerce_wiring.
  static String storeProductDetails(int id) => '/store-product-details/$id';

  /// store_promotions's flow, in commerce_wiring.
  static const String storePromotions = '/store-promotions';

  /// insights_reading_stats's flow, in library_wiring.
  static const String insightsReadingStats = '/insights-reading-stats';

  /// library_collection_stats's flow, in library_wiring.
  static const String libraryCollectionStats = '/library-collection-stats';

  /// library_collections's flow, in library_wiring.
  static const String libraryCollections = '/library-collections';

  /// library_favourites's flow, in library_wiring.
  static const String libraryFavourites = '/library-favourites';

  /// library_history's flow, in library_wiring.
  static const String libraryHistory = '/library-history';

  /// library_reading_lists's flow, in library_wiring.
  static const String libraryReadingLists = '/library-reading-lists';

  /// offline_downloads's flow, in library_wiring.
  static const String offlineDownloads = '/offline-downloads';

  /// developer_feature_flags's flow, in account_wiring.
  static const String developerFeatureFlags = '/developer-feature-flags';

  /// developer_menu's flow, in account_wiring.
  static const String developerMenu = '/developer-menu';

  /// developer_network_inspector's flow, in account_wiring.
  static const String developerNetworkInspector =
      '/developer-network-inspector';

  /// profile_achievements's flow, in account_wiring.
  static const String profileAchievements = '/profile-achievements';

  /// profile_avatar_picker's flow, in account_wiring.
  static String profileAvatarPicker(int id) => '/profile-avatar-picker/$id';

  /// profile_overview's flow, in account_wiring.
  static const String profileOverview = '/profile-overview';

  /// settings_accessibility's flow, in account_wiring.
  static const String settingsAccessibility = '/settings-accessibility';

  /// settings_language's flow, in account_wiring.
  static const String settingsLanguage = '/settings-language';

  /// settings_notifications's flow, in account_wiring.
  static const String settingsNotifications = '/settings-notifications';

  /// settings_privacy's flow, in account_wiring.
  static const String settingsPrivacy = '/settings-privacy';
}

/// The generated result routes (plan 01 §4.3), each pushed and awaited as
/// the hand-written groups' `AppFlows` helpers are (T-0079).
abstract final class GeneratedFlows {
  /// Opens help_contact's flow and waits for its result (null when it
  /// ended without one).
  static Future<String?> helpContact(GoRouter router) =>
      AppFlows.open<String>(router, GeneratedLocations.helpContact);

  /// Opens teams_builder's flow and waits for its result (null when it
  /// ended without one).
  static Future<String?> teamsBuilder(GoRouter router) =>
      AppFlows.open<String>(router, GeneratedLocations.teamsBuilder);

  /// Opens comics_filter_picker's flow and waits for its result (null when it
  /// ended without one).
  static Future<String?> comicsFilterPicker(GoRouter router) =>
      AppFlows.open<String>(router, GeneratedLocations.comicsFilterPicker);

  /// Opens community_review_compose's flow and waits for its result (null when it
  /// ended without one).
  static Future<String?> communityReviewCompose(GoRouter router) =>
      AppFlows.open<String>(router, GeneratedLocations.communityReviewCompose);

  /// Opens store_checkout's flow and waits for its result (null when it
  /// ended without one).
  static Future<String?> storeCheckout(GoRouter router) =>
      AppFlows.open<String>(router, GeneratedLocations.storeCheckout);
}
