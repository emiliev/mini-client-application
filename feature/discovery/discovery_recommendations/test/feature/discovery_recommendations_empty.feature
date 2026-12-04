# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No runs

  @MC-discovery_recommendations-07
  Scenario: An empty list says so
    Given the backend serves {'comics.runs_empty'}
    When I open the runs list
    Then I see {'No runs yet'}
