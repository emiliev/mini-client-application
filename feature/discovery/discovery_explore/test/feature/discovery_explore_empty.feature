# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: A section with nothing to show

  Background:
    Given the backend serves {'characters.teams'}
    And the backend serves {'characters.locations_empty'}
    And the backend serves {'comics.creators'}

  @MC-discovery_explore-05
  Scenario: An empty section says so and the others still show
    When I open the explore
    Then the {'locations'} section shows {'No locations right now.'}
    And the {'teams'} section is ready
    And the {'creators'} section is ready
