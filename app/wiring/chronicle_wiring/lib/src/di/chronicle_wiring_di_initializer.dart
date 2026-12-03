import 'dart:async';

import 'package:chronicle_wiring/src/di/chronicle_clock.dart';
import 'package:chronicle_wiring/src/di/di_initializer.dart';
import 'package:chronicle_wiring/src/routes/chronicle_generated_targets.dart';
import 'package:chronicle_wiring/src/routes/route_targets.dart';
import 'package:chronicle_wiring/src/routes/route_targets_impl.dart';
import 'package:events_chronology/events_chronology.dart' as events_chronology;
import 'package:events_details/events_details.dart' as events_details;
import 'package:events_list/events_list.dart' as events_list;
import 'package:events_participants/events_participants.dart'
    as events_participants;
import 'package:events_search/events_search.dart' as events_search;
import 'package:get_it/get_it.dart';
import 'package:mc_di/mc_di.dart';
import 'package:news_article/news_article.dart' as news_article;
import 'package:news_feed/news_feed.dart' as news_feed;
import 'package:trivia_quiz/trivia_quiz.dart';

/// The chronicle group's root registrations: the navigator implementations
/// (injectable) and the route targets the typed routes resolve (by hand,
/// R15). Needs `RouterDIInitializer`, the session and api auth before it in
/// the root list; a navigator reaches the router only when first used.
class ChronicleWiringDIInitializer extends McDIInitializer {
  const ChronicleWiringDIInitializer() : super(_init);

  static FutureOr<void> _init(GetIt getIt, String? environment) async {
    await const ChronicleNavigatorsDIInitializer().init(getIt);
    getIt.registerLazySingleton<ChronicleRouteTargets>(
      () => ChronicleRouteTargetsImpl(
        trivia: getIt<TriviaQuizNavigator>(),
        clock: chronicleClock,
        nextSeed: chronicleSeed,
      ),
    );
    getIt.registerLazySingleton<ChronicleGeneratedRouteTargets>(
      () => ChronicleGeneratedRouteTargetsImpl(
        eventsChronology: getIt<events_chronology.EventsChronologyNavigator>(),
        eventsDetails: getIt<events_details.EventsDetailsNavigator>(),
        eventsList: getIt<events_list.EventsListNavigator>(),
        eventsParticipants:
            getIt<events_participants.EventsParticipantsNavigator>(),
        eventsSearch: getIt<events_search.EventsSearchNavigator>(),
        newsArticle: getIt<news_article.NewsArticleNavigator>(),
        newsFeed: getIt<news_feed.NewsFeedNavigator>(),
      ),
    );
  }
}
