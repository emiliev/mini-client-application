/// The orders the backend sorts stories in (`orderBy`, CONTRACT.md of
/// `mc_fixtures_comics`); the list always ends on the id, so each is total.
enum StorySort {
  titleAscending('title'),
  titleDescending('-title');

  const StorySort(this.wireName);

  /// The `orderBy` value.
  final String wireName;
}

/// What narrows and orders a search besides the typed prefix. A change of
/// either sends one new request from the first page.
final class StoryFacets {
  const StoryFacets({this.sort = StorySort.titleAscending});

  final StorySort sort;

  StoryFacets withSort(StorySort sort) => StoryFacets(sort: sort);

  @override
  bool operator ==(Object other) => other is StoryFacets && other.sort == sort;

  @override
  int get hashCode => sort.hashCode;

  @override
  String toString() => 'StoryFacets(sort: $sort)';
}

/// What the search asks the backend for: one page of the stories whose
/// title starts with [prefix], ordered by [facets].
final class StoriesSearchQuery {
  const StoriesSearchQuery({
    required this.prefix,
    required this.facets,
    required this.offset,
    required this.limit,
  });

  final String prefix;
  final StoryFacets facets;
  final int offset;
  final int limit;
}
