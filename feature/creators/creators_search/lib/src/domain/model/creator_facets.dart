/// The orders the backend sorts creators in (`orderBy`, CONTRACT.md of
/// `mc_fixtures_comics`); the list always ends on the id, so each is total.
enum CreatorSort {
  nameAscending('name'),
  nameDescending('-name');

  const CreatorSort(this.wireName);

  /// The `orderBy` value.
  final String wireName;
}

/// What narrows and orders a search besides the typed prefix. A change of
/// either sends one new request from the first page.
final class CreatorFacets {
  const CreatorFacets({this.sort = CreatorSort.nameAscending});

  final CreatorSort sort;

  CreatorFacets withSort(CreatorSort sort) => CreatorFacets(sort: sort);

  @override
  bool operator ==(Object other) =>
      other is CreatorFacets && other.sort == sort;

  @override
  int get hashCode => sort.hashCode;

  @override
  String toString() => 'CreatorFacets(sort: $sort)';
}

/// What the search asks the backend for: one page of the creators whose
/// name starts with [prefix], ordered by [facets].
final class CreatorsSearchQuery {
  const CreatorsSearchQuery({
    required this.prefix,
    required this.facets,
    required this.offset,
    required this.limit,
  });

  final String prefix;
  final CreatorFacets facets;
  final int offset;
  final int limit;
}
