# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse issues
  Issues of a series in order. Fans page through the issues, preview one and
  open it.

  Background:
    Given the backend serves {'comics.issues'}

  @MC-series_issues-01 @smoke
  Scenario: The first page lists 20 issues in title order
    When I open the issues list
    Then I see {'Issues'}
    And the backend received {'GET /v1/issues?offset=0&limit=20'}
    And I see the first {20} issues in title order with their bundled art

  @MC-series_issues-02
  Scenario: Scrolling loads the next page once
    When I open the issues list
    And I scroll the issues list until the next page loads
    Then the backend received {1} requests for {'GET /v1/issues?offset=20&limit=20'}
    And the issues list shows {40} issues

  @MC-series_issues-03
  Scenario: The preview hands over to the app exactly once
    When I open the issues list
    And I tap {'Ashgrove #11'}
    Then I see the issue preview for {'Ashgrove #11'}
    When I tap {'Open details'}
    Then the app was asked to open issue {'Ashgrove #11'}

  @MC-series_issues-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the issues list
    And I scroll the issues list until I see {'Brindle #10'}
    And I tap {'Brindle #10'}
    When I swipe back
    Then I don't see the issue preview
    And the issues list keeps its scroll position

  @MC-series_issues-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/issues'} with {'server_error'}
    When I open the issues list
    Then I see {'Issues could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Ashgrove #1'}

  @MC-series_issues-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the issues list
    And I tap {'Ashgrove #11'}
    Then I see {'Details öffnen'}

  @MC-series_issues-08
  Scenario Outline: Tapping a issue previews that issue
    When I open the issues list
    And I tap {<tap>}
    Then I see the issue preview for {<expect>}

    Examples:
      | tap            | expect         |
      | 'Ashgrove #1'  | 'Ashgrove #1'  |
      | 'Ashgrove #11' | 'Ashgrove #11' |
