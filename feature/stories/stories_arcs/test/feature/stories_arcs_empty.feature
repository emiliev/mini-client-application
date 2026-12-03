# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No arcs

  @MC-stories_arcs-07
  Scenario: An empty list says so
    Given the backend serves {'comics.arcs_empty'}
    When I open the arcs list
    Then I see {'No arcs yet'}
