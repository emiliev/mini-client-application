# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse teams
  Teams directory. Fans page through the teams, preview one and open it.

  Background:
    Given the backend serves {'characters.teams'}

  @MC-teams_list-01 @smoke
  Scenario: The first page lists 20 teams in name order
    When I open the teams list
    Then I see {'Teams'}
    And the backend received {'GET /v1/teams?offset=0&limit=20'}
    And I see the first {20} teams in name order with their bundled art

  @MC-teams_list-02
  Scenario: Scrolling loads the next page once
    When I open the teams list
    And I scroll the teams list until the next page loads
    Then the backend received {1} requests for {'GET /v1/teams?offset=20&limit=20'}
    And the teams list shows {40} teams

  @MC-teams_list-03
  Scenario: The preview hands over to the app exactly once
    When I open the teams list
    And I tap {'Amber Guild'}
    Then I see the team preview for {'Amber Guild'}
    When I tap {'Open details'}
    Then the app was asked to open team {'Amber Guild'}

  @MC-teams_list-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the teams list
    And I scroll the teams list until I see {'Copper Wardens'}
    And I tap {'Copper Wardens'}
    When I swipe back
    Then I don't see the team preview
    And the teams list keeps its scroll position

  @MC-teams_list-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/teams'} with {'server_error'}
    When I open the teams list
    Then I see {'Teams could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Amber Brigade'}

  @MC-teams_list-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the teams list
    And I tap {'Amber Guild'}
    Then I see {'Details öffnen'}

  @MC-teams_list-08
  Scenario Outline: Tapping a team previews that team
    When I open the teams list
    And I tap {<tap>}
    Then I see the team preview for {<expect>}

    Examples:
      | tap             | expect          |
      | 'Amber Compact' | 'Amber Compact' |
      | 'Amber Circle'  | 'Amber Circle'  |
