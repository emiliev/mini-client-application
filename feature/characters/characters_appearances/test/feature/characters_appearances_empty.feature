# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No appearances

  @MC-characters_appearances-07
  Scenario: An empty list says so
    Given the backend serves {'characters.appearances_empty'}
    When I open the appearances list
    Then I see {'No appearances yet'}
