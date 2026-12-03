# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse creators
  Creators directory. Fans page through the creators, preview one and open it.

  Background:
    Given the backend serves {'comics.creators'}

  @MC-creators_list-01 @smoke
  Scenario: The first page lists 20 creators in name order
    When I open the creators list
    Then I see {'Creators'}
    And the backend received {'GET /v1/creators?offset=0&limit=20'}
    And I see the first {20} creators in name order with their bundled art

  @MC-creators_list-02
  Scenario: Scrolling loads the next page once
    When I open the creators list
    And I scroll the creators list until the next page loads
    Then the backend received {1} requests for {'GET /v1/creators?offset=20&limit=20'}
    And the creators list shows {40} creators

  @MC-creators_list-03
  Scenario: The preview hands over to the app exactly once
    When I open the creators list
    And I tap {'Ada Ashdown'}
    Then I see the creator preview for {'Ada Ashdown'}
    When I tap {'Open details'}
    Then the app was asked to open creator {'Ada Ashdown'}

  @MC-creators_list-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the creators list
    And I scroll the creators list until I see {'Adrian Holloway'}
    And I tap {'Adrian Holloway'}
    When I swipe back
    Then I don't see the creator preview
    And the creators list keeps its scroll position

  @MC-creators_list-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/creators'} with {'server_error'}
    When I open the creators list
    Then I see {'Creators could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Ada Ashdown'}

  @MC-creators_list-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the creators list
    And I tap {'Ada Ashdown'}
    Then I see {'Details öffnen'}

  @MC-creators_list-08
  Scenario Outline: Tapping a creator previews that creator
    When I open the creators list
    And I tap {<tap>}
    Then I see the creator preview for {<expect>}

    Examples:
      | tap            | expect         |
      | 'Ada Everly'   | 'Ada Everly'   |
      | 'Ada Calloway' | 'Ada Calloway' |
