# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No stories

  @MC-stories_list-07
  Scenario: An empty list says so
    Given the backend serves {'comics.stories_empty'}
    When I open the stories list
    Then I see {'No stories yet'}
