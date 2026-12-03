# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No issues

  @MC-creators_bibliography-07
  Scenario: An empty list says so
    Given the backend serves {'comics.issues_empty'}
    When I open the issues list
    Then I see {'No issues yet'}
