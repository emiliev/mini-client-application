# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse releases
  Weekly release calendar. Fans page through the releases, preview one and
  open it.

  Background:
    Given the backend serves {'comics.releases'}

  @MC-comics_release_calendar-01 @smoke
  Scenario: The first page lists 24 releases in title order
    When I open the releases list
    Then I see {'Release calendar'}
    And the backend received {'GET /v1/releases?offset=0&limit=24'}
    And I see the first {24} releases in title order with their bundled art

  @MC-comics_release_calendar-02
  Scenario: Scrolling loads the next page once
    When I open the releases list
    And I scroll the releases list until the next page loads
    Then the backend received {1} requests for {'GET /v1/releases?offset=24&limit=24'}
    And the releases list shows {48} releases

  @MC-comics_release_calendar-03
  Scenario: The preview hands over to the app exactly once
    When I open the releases list
    And I tap {'April week 1'}
    Then I see the release preview for {'April week 1'}
    When I tap {'Open details'}
    Then the app was asked to open release {'April week 1'}

  @MC-comics_release_calendar-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the releases list
    And I scroll the releases list until I see {'June week 2'}
    And I tap {'June week 2'}
    When I swipe back
    Then I don't see the release preview
    And the releases list keeps its scroll position

  @MC-comics_release_calendar-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/releases'} with {'server_error'}
    When I open the releases list
    Then I see {'Releases could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'April week 1'}

  @MC-comics_release_calendar-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the releases list
    And I tap {'April week 1'}
    Then I see {'Details öffnen'}

  @MC-comics_release_calendar-08
  Scenario Outline: Tapping a release previews that release
    When I open the releases list
    And I tap {<tap>}
    Then I see the release preview for {<expect>}

    Examples:
      | tap            | expect         |
      | 'April week 2' | 'April week 2' |
      | 'April week 4' | 'April week 4' |
