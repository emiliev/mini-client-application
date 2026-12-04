# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: A section with nothing to show

  Background:
    Given the backend serves {'events.events'}
    And the backend serves {'comics.issues_empty'}
    And the backend serves {'editorial.articles'}

  @MC-discovery_home-05
  Scenario: An empty section says so and the others still show
    When I open the discover
    Then the {'issues'} section shows {'No issues right now.'}
    And the {'events'} section is ready
    And the {'news'} section is ready
