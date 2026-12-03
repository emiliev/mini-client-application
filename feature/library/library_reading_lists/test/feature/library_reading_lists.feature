# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse shelves
  User reading lists. Fans page through the shelves, preview one and open it.

  Background:
    Given the backend serves {'library.shelves'}

  @MC-library_reading_lists-01 @smoke
  Scenario: The first page lists 24 shelves in name order
    When I open the shelves list
    Then I see {'Reading lists'}
    And the backend received {'GET /v1/shelves?offset=0&limit=24'}
    And I see the first {24} shelves in name order with their bundled art

  @MC-library_reading_lists-02
  Scenario: Scrolling loads the next page once
    When I open the shelves list
    And I scroll the shelves list until the next page loads
    Then the backend received {1} requests for {'GET /v1/shelves?offset=24&limit=24'}
    And the shelves list shows {48} shelves

  @MC-library_reading_lists-03
  Scenario: The preview hands over to the app exactly once
    When I open the shelves list
    And I tap {'Bedtime favourites'}
    Then I see the shelf preview for {'Bedtime favourites'}
    When I tap {'Open details'}
    Then the app was asked to open shelf {'Bedtime favourites'}

  @MC-library_reading_lists-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the shelves list
    And I scroll the shelves list until I see {'Sunday reads'}
    And I tap {'Sunday reads'}
    When I swipe back
    Then I don't see the shelf preview
    And the shelves list keeps its scroll position

  @MC-library_reading_lists-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/shelves'} with {'server_error'}
    When I open the shelves list
    Then I see {'Shelves could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Bedtime classics'}

  @MC-library_reading_lists-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the shelves list
    And I tap {'Bedtime favourites'}
    Then I see {'Details öffnen'}

  @MC-library_reading_lists-08
  Scenario Outline: Tapping a shelf previews that shelf
    When I open the shelves list
    And I tap {<tap>}
    Then I see the shelf preview for {<expect>}

    Examples:
      | tap                | expect             |
      | 'Bedtime picks'    | 'Bedtime picks'    |
      | 'Bedtime classics' | 'Bedtime classics' |
