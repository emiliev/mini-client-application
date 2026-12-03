// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

/// What the list asks the backend for: one page.
final class AppearancesQuery {
  const AppearancesQuery({
    required this.offset,
    required this.limit,
  });

  final int offset;
  final int limit;
}
