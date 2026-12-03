# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No visits

  @MC-library_history-07
  Scenario: An empty list says so
    Given the backend serves {'library.visits_empty'}
    When I open the visits list
    Then I see {'No visits yet'}
