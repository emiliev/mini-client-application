# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse issues
  A creator's works by role and year. Fans page through the issues, preview
  one and open it.

  Background:
    Given the backend serves {'comics.issues'}

  @MC-creators_bibliography-01 @smoke
  Scenario: The first page lists 20 issues in title order
    When I open the issues list
    Then I see {'Bibliography'}
    And the backend received {'GET /v1/issues?offset=0&limit=20'}
    And I see the first {20} issues in title order with their bundled art

  @MC-creators_bibliography-02
  Scenario: Scrolling loads the next page once
    When I open the issues list
    And I scroll the issues list until the next page loads
    Then the backend received {1} requests for {'GET /v1/issues?offset=20&limit=20'}
    And the issues list shows {40} issues

  @MC-creators_bibliography-03
  Scenario: The preview hands over to the app exactly once
    When I open the issues list
    And I tap {'Ashgrove #11'}
    Then I see the issue preview for {'Ashgrove #11'}
    When I tap {'Open details'}
    Then the app was asked to open issue {'Ashgrove #11'}

  @MC-creators_bibliography-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the issues list
    And I scroll the issues list until I see {'Ashvale #9'}
    And I tap {'Ashvale #9'}
    When I swipe back
    Then I don't see the issue preview
    And the issues list keeps its scroll position

  @MC-creators_bibliography-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/issues'} with {'server_error'}
    When I open the issues list
    Then I see {'Issues could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Ashgrove #1'}

  @MC-creators_bibliography-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the issues list
    And I tap {'Ashgrove #11'}
    Then I see {'Details öffnen'}

  @MC-creators_bibliography-08
  Scenario Outline: Tapping a issue previews that issue
    When I open the issues list
    And I tap {<tap>}
    Then I see the issue preview for {<expect>}

    Examples:
      | tap            | expect         |
      | 'Ashgrove #12' | 'Ashgrove #12' |
      | 'Ashgrove #10' | 'Ashgrove #10' |
