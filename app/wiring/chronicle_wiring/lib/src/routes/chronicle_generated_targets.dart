// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'package:events_chronology/events_chronology.dart' as events_chronology;
import 'package:events_details/events_details.dart' as events_details;
import 'package:events_list/events_list.dart' as events_list;
import 'package:events_participants/events_participants.dart'
    as events_participants;
import 'package:events_search/events_search.dart' as events_search;
import 'package:news_article/news_article.dart' as news_article;
import 'package:news_feed/news_feed.dart' as news_feed;

/// What the chronicle group's generated routes build (R15, T-0079): one
/// member per generated flow.
abstract interface class ChronicleGeneratedRouteTargets {
  /// events_chronology: `/events-chronology`.
  events_chronology.EventsChronologyFlow eventsChronology();

  /// events_details: `/events-details/:id`.
  events_details.EventsDetailsFlow eventsDetails(int id);

  /// events_list: `/events-list`.
  events_list.EventsListFlow eventsList();

  /// events_participants: `/events-participants/:id`.
  events_participants.EventsParticipantsFlow eventsParticipants(int id);

  /// events_search: `/events-search`.
  events_search.EventsSearchFlow eventsSearch({String? query});

  /// news_article: `/news-article/:id`.
  news_article.NewsArticleFlow newsArticle(int id);

  /// news_feed: `/news-feed`.
  news_feed.NewsFeedFlow newsFeed();
}

/// Builds each generated route's flow (unannotated: no generator reads it).
class ChronicleGeneratedRouteTargetsImpl
    implements ChronicleGeneratedRouteTargets {
  const ChronicleGeneratedRouteTargetsImpl({
    required events_chronology.EventsChronologyNavigator eventsChronology,
    required events_details.EventsDetailsNavigator eventsDetails,
    required events_list.EventsListNavigator eventsList,
    required events_participants.EventsParticipantsNavigator eventsParticipants,
    required events_search.EventsSearchNavigator eventsSearch,
    required news_article.NewsArticleNavigator newsArticle,
    required news_feed.NewsFeedNavigator newsFeed,
  }) : _eventsChronology = eventsChronology,
       _eventsDetails = eventsDetails,
       _eventsList = eventsList,
       _eventsParticipants = eventsParticipants,
       _eventsSearch = eventsSearch,
       _newsArticle = newsArticle,
       _newsFeed = newsFeed;

  final events_chronology.EventsChronologyNavigator _eventsChronology;
  final events_details.EventsDetailsNavigator _eventsDetails;
  final events_list.EventsListNavigator _eventsList;
  final events_participants.EventsParticipantsNavigator _eventsParticipants;
  final events_search.EventsSearchNavigator _eventsSearch;
  final news_article.NewsArticleNavigator _newsArticle;
  final news_feed.NewsFeedNavigator _newsFeed;

  @override
  events_chronology.EventsChronologyFlow eventsChronology() =>
      events_chronology.EventsChronologyFlow(navigator: _eventsChronology);

  @override
  events_details.EventsDetailsFlow eventsDetails(int id) =>
      events_details.EventsDetailsFlow(
        navigator: _eventsDetails,
        eventId: events_details.EventId(id),
      );

  @override
  events_list.EventsListFlow eventsList() =>
      events_list.EventsListFlow(navigator: _eventsList);

  @override
  events_participants.EventsParticipantsFlow eventsParticipants(int id) =>
      events_participants.EventsParticipantsFlow(
        navigator: _eventsParticipants,
        eventId: events_participants.EventId(id),
      );

  @override
  events_search.EventsSearchFlow eventsSearch({String? query}) =>
      events_search.EventsSearchFlow(
        navigator: _eventsSearch,
        initialQuery: query,
      );

  @override
  news_article.NewsArticleFlow newsArticle(int id) =>
      news_article.NewsArticleFlow(
        navigator: _newsArticle,
        articleId: news_article.ArticleId(id),
      );

  @override
  news_feed.NewsFeedFlow newsFeed() =>
      news_feed.NewsFeedFlow(navigator: _newsFeed);
}
