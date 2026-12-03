# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No creators

  @MC-creators_list-07
  Scenario: An empty list says so
    Given the backend serves {'comics.creators_empty'}
    When I open the creators list
    Then I see {'No creators yet'}
