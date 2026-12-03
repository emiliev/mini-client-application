// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'package:chronicle_wiring/src/routes/chronicle_generated_targets.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mc_di/mc_di.dart';

part 'chronicle_generated_routes.g.dart';

/// The chronicle group's generated flows (`mcgen wire`, T-0079): one
/// absolute route each; the app nests them under home (F-0049).
List<RouteBase> get chronicleGeneratedRoutes => $appRoutes;

/// `/events-chronology`: events_chronology's flow (generated).
@TypedGoRoute<EventsChronologyRoute>(
  path: '/events-chronology',
  name: 'events_chronology',
)
class EventsChronologyRoute extends GoRouteData with $EventsChronologyRoute {
  const EventsChronologyRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<ChronicleGeneratedRouteTargets>().eventsChronology();
}

/// `/events-details/:id`: events_details's flow (generated).
@TypedGoRoute<EventsDetailsRoute>(
  path: '/events-details/:id',
  name: 'events_details',
)
class EventsDetailsRoute extends GoRouteData with $EventsDetailsRoute {
  const EventsDetailsRoute({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<ChronicleGeneratedRouteTargets>().eventsDetails(id);
}

/// `/events-list`: events_list's flow (generated).
@TypedGoRoute<EventsListRoute>(path: '/events-list', name: 'events_list')
class EventsListRoute extends GoRouteData with $EventsListRoute {
  const EventsListRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<ChronicleGeneratedRouteTargets>().eventsList();
}

/// `/events-participants/:id`: events_participants's flow (generated).
@TypedGoRoute<EventsParticipantsRoute>(
  path: '/events-participants/:id',
  name: 'events_participants',
)
class EventsParticipantsRoute extends GoRouteData
    with $EventsParticipantsRoute {
  const EventsParticipantsRoute({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<ChronicleGeneratedRouteTargets>().eventsParticipants(id);
}

/// `/events-search`: events_search's flow (generated).
@TypedGoRoute<EventsSearchRoute>(path: '/events-search', name: 'events_search')
class EventsSearchRoute extends GoRouteData with $EventsSearchRoute {
  const EventsSearchRoute({this.q});

  final String? q;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<ChronicleGeneratedRouteTargets>().eventsSearch(query: q);
}

/// `/news-article/:id`: news_article's flow (generated).
@TypedGoRoute<NewsArticleRoute>(path: '/news-article/:id', name: 'news_article')
class NewsArticleRoute extends GoRouteData with $NewsArticleRoute {
  const NewsArticleRoute({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<ChronicleGeneratedRouteTargets>().newsArticle(id);
}

/// `/news-feed`: news_feed's flow (generated).
@TypedGoRoute<NewsFeedRoute>(path: '/news-feed', name: 'news_feed')
class NewsFeedRoute extends GoRouteData with $NewsFeedRoute {
  const NewsFeedRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<ChronicleGeneratedRouteTargets>().newsFeed();
}
