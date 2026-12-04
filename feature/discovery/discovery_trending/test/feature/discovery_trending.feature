# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse issues
  Trending now. Fans page through the issues, preview one and open it.

  Background:
    Given the backend serves {'comics.issues'}

  @MC-discovery_trending-01 @smoke
  Scenario: The first page lists 20 issues in title order
    When I open the issues list
    Then I see {'Trending'}
    And the backend received {'GET /v1/issues?offset=0&limit=20'}
    And I see the first {20} issues in title order with their bundled art

  @MC-discovery_trending-02
  Scenario: Scrolling loads the next page once
    When I open the issues list
    And I scroll the issues list until the next page loads
    Then the backend received {1} requests for {'GET /v1/issues?offset=20&limit=20'}
    And the issues list shows {40} issues

  @MC-discovery_trending-03
  Scenario: The preview hands over to the app exactly once
    When I open the issues list
    And I tap {'Ashgrove #1'}
    Then I see the issue preview for {'Ashgrove #1'}
    When I tap {'Open details'}
    Then the app was asked to open issue {'Ashgrove #1'}

  @MC-discovery_trending-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the issues list
    And I scroll the issues list until I see {'Brindle #1'}
    And I tap {'Brindle #1'}
    When I swipe back
    Then I don't see the issue preview
    And the issues list keeps its scroll position

  @MC-discovery_trending-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/issues'} with {'server_error'}
    When I open the issues list
    Then I see {'Issues could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Ashgrove #1'}

  @MC-discovery_trending-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the issues list
    And I tap {'Ashgrove #1'}
    Then I see {'Details öffnen'}

  @MC-discovery_trending-08
  Scenario Outline: Tapping a issue previews that issue
    When I open the issues list
    And I tap {<tap>}
    Then I see the issue preview for {<expect>}

    Examples:
      | tap            | expect         |
      | 'Ashgrove #1'  | 'Ashgrove #1'  |
      | 'Ashgrove #12' | 'Ashgrove #12' |
