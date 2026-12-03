# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: A section with nothing to show

  Background:
    Given the backend serves {'library.volumes'}
    And the backend serves {'library.shelves'}
    And the backend serves {'library.favourites_empty'}

  @MC-library_collection_stats-05
  Scenario: An empty section says so and the others still show
    When I open the collection stats
    Then the {'favourites'} section shows {'No favourites right now.'}
    And the {'owned'} section is ready
    And the {'shelves'} section is ready
