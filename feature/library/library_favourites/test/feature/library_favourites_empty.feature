# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No favourites

  @MC-library_favourites-07
  Scenario: An empty list says so
    Given the backend serves {'library.favourites_empty'}
    When I open the favourites list
    Then I see {'No favourites yet'}
