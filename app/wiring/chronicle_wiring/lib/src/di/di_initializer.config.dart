// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:app_core/app_core.dart' as _i130;
import 'package:chronicle_wiring/src/navigators/events_chronology_navigator_impl.dart'
    as _i561;
import 'package:chronicle_wiring/src/navigators/events_details_navigator_impl.dart'
    as _i277;
import 'package:chronicle_wiring/src/navigators/events_list_navigator_impl.dart'
    as _i631;
import 'package:chronicle_wiring/src/navigators/events_participants_navigator_impl.dart'
    as _i345;
import 'package:chronicle_wiring/src/navigators/events_search_navigator_impl.dart'
    as _i737;
import 'package:chronicle_wiring/src/navigators/news_article_navigator_impl.dart'
    as _i753;
import 'package:chronicle_wiring/src/navigators/news_feed_navigator_impl.dart'
    as _i42;
import 'package:chronicle_wiring/src/navigators/trivia_quiz_navigator_impl.dart'
    as _i409;
import 'package:events_chronology/events_chronology.dart' as _i214;
import 'package:events_details/events_details.dart' as _i28;
import 'package:events_list/events_list.dart' as _i396;
import 'package:events_participants/events_participants.dart' as _i351;
import 'package:events_search/events_search.dart' as _i906;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mc_session/mc_session.dart' as _i884;
import 'package:news_article/news_article.dart' as _i760;
import 'package:news_feed/news_feed.dart' as _i6;
import 'package:trivia_quiz/trivia_quiz.dart' as _i754;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i214.EventsChronologyNavigator>(
      () => _i561.EventsChronologyNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i754.TriviaQuizNavigator>(
      () => _i409.TriviaQuizNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i6.NewsFeedNavigator>(
      () => _i42.NewsFeedNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i396.EventsListNavigator>(
      () => _i631.EventsListNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i351.EventsParticipantsNavigator>(
      () => _i345.EventsParticipantsNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i28.EventsDetailsNavigator>(
      () => _i277.EventsDetailsNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i906.EventsSearchNavigator>(
      () => _i737.EventsSearchNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i760.NewsArticleNavigator>(
      () => _i753.NewsArticleNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    return this;
  }
}
