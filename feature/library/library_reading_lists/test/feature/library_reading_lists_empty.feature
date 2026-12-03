# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No shelves

  @MC-library_reading_lists-07
  Scenario: An empty list says so
    Given the backend serves {'library.shelves_empty'}
    When I open the shelves list
    Then I see {'No shelves yet'}
