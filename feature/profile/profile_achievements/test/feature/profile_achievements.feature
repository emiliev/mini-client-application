# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse achievements
  Badges and achievements. Fans page through the achievements, preview one and
  open it.

  Background:
    Given the backend serves {'identity.achievements'}

  @MC-profile_achievements-01 @smoke
  Scenario: The first page lists 24 achievements in name order
    When I open the achievements list
    Then I see {'Achievements'}
    And the backend received {'GET /v1/achievements?offset=0&limit=24'}
    And I see the first {24} achievements in name order with their bundled art

  @MC-profile_achievements-02
  Scenario: Scrolling loads the next page once
    When I open the achievements list
    And I scroll the achievements list until the next page loads
    Then the backend received {1} requests for {'GET /v1/achievements?offset=24&limit=24'}
    And the achievements list shows {48} achievements

  @MC-profile_achievements-03
  Scenario: The preview hands over to the app exactly once
    When I open the achievements list
    And I tap {'Bronze Collector'}
    Then I see the achievement preview for {'Bronze Collector'}
    When I tap {'Open details'}
    Then the app was asked to open achievement {'Bronze Collector'}

  @MC-profile_achievements-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the achievements list
    And I scroll the achievements list until I see {'Iron Archivist'}
    And I tap {'Iron Archivist'}
    When I swipe back
    Then I don't see the achievement preview
    And the achievements list keeps its scroll position

  @MC-profile_achievements-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/achievements'} with {'server_error'}
    When I open the achievements list
    Then I see {'Achievements could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Bronze Archivist'}

  @MC-profile_achievements-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the achievements list
    And I tap {'Bronze Collector'}
    Then I see {'Details öffnen'}

  @MC-profile_achievements-08
  Scenario Outline: Tapping a achievement previews that achievement
    When I open the achievements list
    And I tap {<tap>}
    Then I see the achievement preview for {<expect>}

    Examples:
      | tap                   | expect                |
      | 'Bronze Collector'    | 'Bronze Collector'    |
      | 'Bronze Binge Reader' | 'Bronze Binge Reader' |
