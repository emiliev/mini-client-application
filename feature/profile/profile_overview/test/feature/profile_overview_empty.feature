# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: A section with nothing to show

  Background:
    Given the backend serves {'characters.teams'}
    And the backend serves {'characters.locations'}
    And the backend serves {'comics.creators_empty'}

  @MC-profile_overview-05
  Scenario: An empty section says so and the others still show
    When I open the my profile
    Then the {'creators'} section shows {'No creators right now.'}
    And the {'teams'} section is ready
    And the {'places'} section is ready
