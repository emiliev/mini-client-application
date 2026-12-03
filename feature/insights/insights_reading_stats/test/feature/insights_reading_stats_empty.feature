# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: A section with nothing to show

  Background:
    Given the backend serves {'library.visits_empty'}
    And the backend serves {'library.downloads'}
    And the backend serves {'library.volumes'}

  @MC-insights_reading_stats-05
  Scenario: An empty section says so and the others still show
    When I open the reading stats
    Then the {'recent'} section shows {'No visits right now.'}
    And the {'downloads'} section is ready
    And the {'collection'} section is ready
