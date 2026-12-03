/// The orders the backend sorts runs in (`orderBy`, CONTRACT.md of
/// `mc_fixtures_comics`); the list always ends on the id, so each is total.
enum RunSort {
  titleAscending('title'),
  titleDescending('-title');

  const RunSort(this.wireName);

  /// The `orderBy` value.
  final String wireName;
}

/// What narrows and orders a search besides the typed prefix. A change of
/// either sends one new request from the first page.
final class RunFacets {
  const RunFacets({this.sort = RunSort.titleAscending});

  final RunSort sort;

  RunFacets withSort(RunSort sort) => RunFacets(sort: sort);

  @override
  bool operator ==(Object other) => other is RunFacets && other.sort == sort;

  @override
  int get hashCode => sort.hashCode;

  @override
  String toString() => 'RunFacets(sort: $sort)';
}

/// What the search asks the backend for: one page of the runs whose
/// title starts with [prefix], ordered by [facets].
final class RunsSearchQuery {
  const RunsSearchQuery({
    required this.prefix,
    required this.facets,
    required this.offset,
    required this.limit,
  });

  final String prefix;
  final RunFacets facets;
  final int offset;
  final int limit;
}
