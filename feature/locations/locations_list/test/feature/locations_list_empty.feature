# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No locations

  @MC-locations_list-07
  Scenario: An empty list says so
    Given the backend serves {'characters.locations_empty'}
    When I open the locations list
    Then I see {'No locations yet'}
