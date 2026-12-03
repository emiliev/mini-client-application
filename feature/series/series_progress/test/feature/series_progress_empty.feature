# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: A section with nothing to show

  Background:
    Given the backend serves {'comics.issues_empty'}
    And the backend serves {'comics.runs'}
    And the backend serves {'comics.creators'}

  @MC-series_progress-05
  Scenario: An empty section says so and the others still show
    When I open the reading progress
    Then the {'continue_reading'} section shows {'No issues right now.'}
    And the {'following'} section is ready
    And the {'creators'} section is ready
