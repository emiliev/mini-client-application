# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No releases

  @MC-comics_release_calendar-07
  Scenario: An empty list says so
    Given the backend serves {'comics.releases_empty'}
    When I open the releases list
    Then I see {'No releases yet'}
