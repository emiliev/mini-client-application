# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No downloads

  @MC-offline_downloads-07
  Scenario: An empty list says so
    Given the backend serves {'library.downloads_empty'}
    When I open the downloads list
    Then I see {'No downloads yet'}
