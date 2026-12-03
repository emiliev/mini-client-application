import 'package:series_search/src/l10n/series_search_l10n.dart';

/// What the empty view says when nothing matched [query]. Shared by the
/// `empty` state and the paged list's own empty view.
String emptySearchMessage(SeriesSearchL10n l10n, String query) =>
    l10n.seriesSearchEmptyMessage(query);
