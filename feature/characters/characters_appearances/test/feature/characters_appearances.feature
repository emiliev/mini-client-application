# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse appearances
  A character's comics/series/events appearances (refs only). Fans page
  through the appearances, preview one and open it.

  Background:
    Given the backend serves {'characters.appearances'}

  @MC-characters_appearances-01 @smoke
  Scenario: The first page lists 20 appearances in title order
    When I open the appearances list
    Then I see {'Appearances'}
    And the backend received {'GET /v1/appearances?offset=0&limit=20'}
    And I see the first {20} appearances in title order with their bundled art

  @MC-characters_appearances-02
  Scenario: Scrolling loads the next page once
    When I open the appearances list
    And I scroll the appearances list until the next page loads
    Then the backend received {1} requests for {'GET /v1/appearances?offset=20&limit=20'}
    And the appearances list shows {40} appearances

  @MC-characters_appearances-03
  Scenario: The preview hands over to the app exactly once
    When I open the appearances list
    And I tap {'Ashfall #4'}
    Then I see the appearance preview for {'Ashfall #4'}
    When I tap {'Open details'}
    Then the app was asked to open appearance {'Ashfall #4'}

  @MC-characters_appearances-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the appearances list
    And I scroll the appearances list until I see {'Duskline #5'}
    And I tap {'Duskline #5'}
    When I swipe back
    Then I don't see the appearance preview
    And the appearances list keeps its scroll position

  @MC-characters_appearances-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/appearances'} with {'server_error'}
    When I open the appearances list
    Then I see {'Appearances could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Ashfall #1'}

  @MC-characters_appearances-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the appearances list
    And I tap {'Ashfall #4'}
    Then I see {'Details öffnen'}

  @MC-characters_appearances-08
  Scenario Outline: Tapping a appearance previews that appearance
    When I open the appearances list
    And I tap {<tap>}
    Then I see the appearance preview for {<expect>}

    Examples:
      | tap          | expect       |
      | 'Ashfall #3' | 'Ashfall #3' |
      | 'Ashfall #1' | 'Ashfall #1' |
