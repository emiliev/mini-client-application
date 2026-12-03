# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No teams

  @MC-teams_list-07
  Scenario: An empty list says so
    Given the backend serves {'characters.teams_empty'}
    When I open the teams list
    Then I see {'No teams yet'}
