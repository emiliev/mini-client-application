// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'package:discovery_explore/discovery_explore.dart' as discovery_explore;
import 'package:discovery_home/discovery_home.dart' as discovery_home;
import 'package:discovery_recommendations/discovery_recommendations.dart'
    as discovery_recommendations;
import 'package:discovery_trending/discovery_trending.dart'
    as discovery_trending;
import 'package:flutter/foundation.dart';
import 'package:help_center/help_center.dart' as help_center;
import 'package:help_contact/help_contact.dart' as help_contact;
import 'package:help_glossary/help_glossary.dart' as help_glossary;
import 'package:notifications_details/notifications_details.dart'
    as notifications_details;
import 'package:notifications_inbox/notifications_inbox.dart'
    as notifications_inbox;
import 'package:system_status/system_status.dart' as system_status;

/// What the discovery group's generated routes build (R15, T-0079): one
/// member per generated flow.
abstract interface class DiscoveryGeneratedRouteTargets {
  /// discovery_explore: `/discovery-explore`.
  discovery_explore.DiscoveryExploreFlow discoveryExplore();

  /// discovery_home: `/discovery-home`.
  discovery_home.DiscoveryHomeFlow discoveryHome();

  /// discovery_recommendations: `/discovery-recommendations`.
  discovery_recommendations.DiscoveryRecommendationsFlow
  discoveryRecommendations();

  /// discovery_trending: `/discovery-trending`.
  discovery_trending.DiscoveryTrendingFlow discoveryTrending();

  /// help_center: `/help-center`.
  help_center.HelpCenterFlow helpCenter({String? query});

  /// help_contact: `/me/help-contact`.
  help_contact.HelpContactFlow helpContact({
    required ValueChanged<String?> onComplete,
  });

  /// help_glossary: `/help-glossary`.
  help_glossary.HelpGlossaryFlow helpGlossary();

  /// notifications_details: `/notifications-details/:id`.
  notifications_details.NotificationsDetailsFlow notificationsDetails(int id);

  /// notifications_inbox: `/notifications-inbox`.
  notifications_inbox.NotificationsInboxFlow notificationsInbox();

  /// system_status: `/system-status/:id`.
  system_status.SystemStatusFlow systemStatus(int id);
}

/// Builds each generated route's flow (unannotated: no generator reads it).
class DiscoveryGeneratedRouteTargetsImpl
    implements DiscoveryGeneratedRouteTargets {
  const DiscoveryGeneratedRouteTargetsImpl({
    required discovery_explore.DiscoveryExploreNavigator discoveryExplore,
    required discovery_home.DiscoveryHomeNavigator discoveryHome,
    required discovery_recommendations.DiscoveryRecommendationsNavigator
    discoveryRecommendations,
    required discovery_trending.DiscoveryTrendingNavigator discoveryTrending,
    required help_center.HelpCenterNavigator helpCenter,
    required help_contact.HelpContactNavigator helpContact,
    required help_glossary.HelpGlossaryNavigator helpGlossary,
    required notifications_details.NotificationsDetailsNavigator
    notificationsDetails,
    required notifications_inbox.NotificationsInboxNavigator notificationsInbox,
    required system_status.SystemStatusNavigator systemStatus,
  }) : _discoveryExplore = discoveryExplore,
       _discoveryHome = discoveryHome,
       _discoveryRecommendations = discoveryRecommendations,
       _discoveryTrending = discoveryTrending,
       _helpCenter = helpCenter,
       _helpContact = helpContact,
       _helpGlossary = helpGlossary,
       _notificationsDetails = notificationsDetails,
       _notificationsInbox = notificationsInbox,
       _systemStatus = systemStatus;

  final discovery_explore.DiscoveryExploreNavigator _discoveryExplore;
  final discovery_home.DiscoveryHomeNavigator _discoveryHome;
  final discovery_recommendations.DiscoveryRecommendationsNavigator
  _discoveryRecommendations;
  final discovery_trending.DiscoveryTrendingNavigator _discoveryTrending;
  final help_center.HelpCenterNavigator _helpCenter;
  final help_contact.HelpContactNavigator _helpContact;
  final help_glossary.HelpGlossaryNavigator _helpGlossary;
  final notifications_details.NotificationsDetailsNavigator
  _notificationsDetails;
  final notifications_inbox.NotificationsInboxNavigator _notificationsInbox;
  final system_status.SystemStatusNavigator _systemStatus;

  @override
  discovery_explore.DiscoveryExploreFlow discoveryExplore() =>
      discovery_explore.DiscoveryExploreFlow(navigator: _discoveryExplore);

  @override
  discovery_home.DiscoveryHomeFlow discoveryHome() =>
      discovery_home.DiscoveryHomeFlow(navigator: _discoveryHome);

  @override
  discovery_recommendations.DiscoveryRecommendationsFlow
  discoveryRecommendations() =>
      discovery_recommendations.DiscoveryRecommendationsFlow(
        navigator: _discoveryRecommendations,
      );

  @override
  discovery_trending.DiscoveryTrendingFlow discoveryTrending() =>
      discovery_trending.DiscoveryTrendingFlow(navigator: _discoveryTrending);

  @override
  help_center.HelpCenterFlow helpCenter({String? query}) =>
      help_center.HelpCenterFlow(navigator: _helpCenter, initialQuery: query);

  @override
  help_contact.HelpContactFlow helpContact({
    required ValueChanged<String?> onComplete,
  }) => help_contact.HelpContactFlow(
    navigator: _helpContact,
    onComplete: (result) => onComplete(result?.value),
  );

  @override
  help_glossary.HelpGlossaryFlow helpGlossary() =>
      help_glossary.HelpGlossaryFlow(navigator: _helpGlossary);

  @override
  notifications_details.NotificationsDetailsFlow notificationsDetails(int id) =>
      notifications_details.NotificationsDetailsFlow(
        navigator: _notificationsDetails,
        alertId: notifications_details.AlertId(id),
      );

  @override
  notifications_inbox.NotificationsInboxFlow notificationsInbox() =>
      notifications_inbox.NotificationsInboxFlow(
        navigator: _notificationsInbox,
      );

  @override
  system_status.SystemStatusFlow systemStatus(int id) =>
      system_status.SystemStatusFlow(
        navigator: _systemStatus,
        serviceId: system_status.ServiceId(id),
      );
}
