/// The orders the backend sorts issues in (`orderBy`, CONTRACT.md of
/// `mc_fixtures_comics`); the list always ends on the id, so each is total.
enum IssueSort {
  titleAscending('title'),
  titleDescending('-title');

  const IssueSort(this.wireName);

  /// The `orderBy` value.
  final String wireName;
}

/// What narrows and orders a search besides the typed prefix. A change of
/// either sends one new request from the first page.
final class IssueFacets {
  const IssueFacets({this.sort = IssueSort.titleAscending});

  final IssueSort sort;

  IssueFacets withSort(IssueSort sort) => IssueFacets(sort: sort);

  @override
  bool operator ==(Object other) => other is IssueFacets && other.sort == sort;

  @override
  int get hashCode => sort.hashCode;

  @override
  String toString() => 'IssueFacets(sort: $sort)';
}

/// What the search asks the backend for: one page of the issues whose
/// title starts with [prefix], ordered by [facets].
final class IssuesSearchQuery {
  const IssuesSearchQuery({
    required this.prefix,
    required this.facets,
    required this.offset,
    required this.limit,
  });

  final String prefix;
  final IssueFacets facets;
  final int offset;
  final int limit;
}
