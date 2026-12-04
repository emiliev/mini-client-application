# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse leaders
  Trivia and activity leaderboard. Fans page through the leaders, preview one
  and open it.

  Background:
    Given the backend serves {'community.leaders'}

  @MC-community_leaderboard-01 @smoke
  Scenario: The first page lists 20 leaders in handle order
    When I open the leaders list
    Then I see {'Leaderboard'}
    And the backend received {'GET /v1/leaders?offset=0&limit=20'}
    And I see the first {20} leaders in handle order with their bundled art

  @MC-community_leaderboard-02
  Scenario: Scrolling loads the next page once
    When I open the leaders list
    And I scroll the leaders list until the next page loads
    Then the backend received {1} requests for {'GET /v1/leaders?offset=20&limit=20'}
    And the leaders list shows {40} leaders

  @MC-community_leaderboard-03
  Scenario: The preview hands over to the app exactly once
    When I open the leaders list
    And I tap {'Amber Lou'}
    Then I see the leader preview for {'Amber Lou'}
    When I tap {'Open details'}
    Then the app was asked to open leader {'Amber Lou'}

  @MC-community_leaderboard-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the leaders list
    And I scroll the leaders list until I see {'Midnight Owl'}
    And I tap {'Midnight Owl'}
    When I swipe back
    Then I don't see the leader preview
    And the leaders list keeps its scroll position

  @MC-community_leaderboard-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/leaders'} with {'server_error'}
    When I open the leaders list
    Then I see {'Leaders could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Amber Collector'}

  @MC-community_leaderboard-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the leaders list
    And I tap {'Amber Lou'}
    Then I see {'Details öffnen'}

  @MC-community_leaderboard-08
  Scenario Outline: Tapping a leader previews that leader
    When I open the leaders list
    And I tap {<tap>}
    Then I see the leader preview for {<expect>}

    Examples:
      | tap         | expect      |
      | 'Amber Fox' | 'Amber Fox' |
      | 'Amber Lou' | 'Amber Lou' |
