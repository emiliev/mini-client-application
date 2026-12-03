/// The orders the backend sorts events in (`orderBy`, CONTRACT.md of
/// `mc_fixtures_events`); the list always ends on the id, so each is total.
enum EventSort {
  nameAscending('name'),
  nameDescending('-name');

  const EventSort(this.wireName);

  /// The `orderBy` value.
  final String wireName;
}

/// What narrows and orders a search besides the typed prefix. A change of
/// either sends one new request from the first page.
final class EventFacets {
  const EventFacets({this.sort = EventSort.nameAscending});

  final EventSort sort;

  EventFacets withSort(EventSort sort) => EventFacets(sort: sort);

  @override
  bool operator ==(Object other) => other is EventFacets && other.sort == sort;

  @override
  int get hashCode => sort.hashCode;

  @override
  String toString() => 'EventFacets(sort: $sort)';
}

/// What the search asks the backend for: one page of the events whose
/// name starts with [prefix], ordered by [facets].
final class EventsSearchQuery {
  const EventsSearchQuery({
    required this.prefix,
    required this.facets,
    required this.offset,
    required this.limit,
  });

  final String prefix;
  final EventFacets facets;
  final int offset;
  final int limit;
}
