# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse comments
  Threaded comments. Fans page through the comments, preview one and open it.

  Background:
    Given the backend serves {'community.comments'}

  @MC-community_comments-01 @smoke
  Scenario: The first page lists 20 comments in line order
    When I open the comments list
    Then I see {'Comments'}
    And the backend received {'GET /v1/comments?offset=0&limit=20'}
    And I see the first {20} comments in line order with their bundled art

  @MC-community_comments-02
  Scenario: Scrolling loads the next page once
    When I open the comments list
    And I scroll the comments list until the next page loads
    Then the backend received {1} requests for {'GET /v1/comments?offset=20&limit=20'}
    And the comments list shows {40} comments

  @MC-community_comments-03
  Scenario: The preview hands over to the app exactly once
    When I open the comments list
    And I tap {'Called that panel'}
    Then I see the comment preview for {'Called that panel'}
    When I tap {'Open details'}
    Then the app was asked to open comment {'Called that panel'}

  @MC-community_comments-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the comments list
    And I scroll the comments list until I see {'Missed that panel'}
    And I tap {'Missed that panel'}
    When I swipe back
    Then I don't see the comment preview
    And the comments list keeps its scroll position

  @MC-community_comments-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/comments'} with {'server_error'}
    When I open the comments list
    Then I see {'Comments could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Called that cameo'}

  @MC-community_comments-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the comments list
    And I tap {'Called that panel'}
    Then I see {'Details öffnen'}

  @MC-community_comments-08
  Scenario Outline: Tapping a comment previews that comment
    When I open the comments list
    And I tap {<tap>}
    Then I see the comment preview for {<expect>}

    Examples:
      | tap                 | expect              |
      | 'Called that panel' | 'Called that panel' |
      | 'Called that cameo' | 'Called that cameo' |
