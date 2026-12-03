# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No volumes

  @MC-library_collections-07
  Scenario: An empty list says so
    Given the backend serves {'library.volumes_empty'}
    When I open the volumes list
    Then I see {'No volumes yet'}
