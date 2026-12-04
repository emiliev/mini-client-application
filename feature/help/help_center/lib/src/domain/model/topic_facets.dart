/// The orders the backend sorts topics in (`orderBy`, CONTRACT.md of
/// `mc_fixtures_editorial`); the list always ends on the id, so each is total.
enum TopicSort {
  titleAscending('title'),
  titleDescending('-title');

  const TopicSort(this.wireName);

  /// The `orderBy` value.
  final String wireName;
}

/// What narrows and orders a search besides the typed prefix. A change of
/// either sends one new request from the first page.
final class TopicFacets {
  const TopicFacets({this.sort = TopicSort.titleAscending});

  final TopicSort sort;

  TopicFacets withSort(TopicSort sort) => TopicFacets(sort: sort);

  @override
  bool operator ==(Object other) => other is TopicFacets && other.sort == sort;

  @override
  int get hashCode => sort.hashCode;

  @override
  String toString() => 'TopicFacets(sort: $sort)';
}

/// What the search asks the backend for: one page of the topics whose
/// title starts with [prefix], ordered by [facets].
final class TopicsSearchQuery {
  const TopicsSearchQuery({
    required this.prefix,
    required this.facets,
    required this.offset,
    required this.limit,
  });

  final String prefix;
  final TopicFacets facets;
  final int offset;
  final int limit;
}
