# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Create a team in 3 steps
  Build-your-team wizard with roster rules and power budget. A team is created
  field by field and a review. The wizard keeps every value, sends one request
  and ends with the new team's id.

  Background:
    Given the backend serves {'identity.default'}
    And the backend serves {'characters.teams'}
    And I am signed in as {'reader@mini-client.test'}

  @MC-teams_builder-01 @smoke
  Scenario: The first step opens with an empty team name
    When I open the team flow
    Then I am on step {1}
    And I see {'Build a team'}
    And the field {'Team name'} shows {''}

  @MC-teams_builder-02
  Scenario: An empty team name blocks the first step
    When I open the team flow
    And I tap {'Next'}
    Then the error {'Enter a team name.'} shows under the field {'Team name'}
    And I am on step {1}

  @MC-teams_builder-03
  Scenario: Back keeps what was entered
    When I open the team flow
    And I enter {'Harbor Lights'} in the field {'Team name'}
    And I tap {'Next'}
    Then I am on step {2}
    When I tap {'Back'}
    Then I am on step {1}
    And the field {'Team name'} shows {'Harbor Lights'}

  @MC-teams_builder-04
  Scenario: Finishing sends one request and ends with the new id
    When I open the team flow
    And I enter {'Harbor Lights'} in the field {'Team name'}
    And I tap {'Next'}
    And I enter {'We keep the night watch.'} in the field {'Motto'}
    And I tap {'Next'}
    Then I am on step {3}
    And I see {'Team name: Harbor Lights'}
    When I tap {'Send team'}
    Then the backend received {1} requests for {'POST /v1/me/teams'}
    And the flow completed with {'tm-1'}

  @MC-teams_builder-05
  Scenario: A double tap on the last step sends one request
    When I open the team flow
    And I enter {'Harbor Lights'} in the field {'Team name'}
    And I tap {'Next'}
    And I enter {'We keep the night watch.'} in the field {'Motto'}
    And I tap {'Next'}
    And I tap {'Send team'} twice in quick succession
    Then the backend received {1} requests for {'POST /v1/me/teams'}
    And the flow completed with {'tm-1'}

  @MC-teams_builder-06
  Scenario: A team name the backend refuses takes the wizard back to the first step
    When I open the team flow
    And I enter {'Harbor League'} in the field {'Team name'}
    And I tap {'Next'}
    And I enter {'We keep the night watch.'} in the field {'Motto'}
    And I tap {'Next'}
    When I tap {'Send team'}
    Then the backend answered {'POST /v1/me/teams'} with {400}
    And I am on step {1}
    And the error {'This team name was not accepted.'} shows under the field {'Team name'}
    And the flow has not completed

  @MC-teams_builder-07
  Scenario: A too long team name is refused before a request is spent on it
    When I open the team flow
    And I enter {'ddddddddddddddddddddddddddddddddddddddddddddddddd'} in the field {'Team name'}
    Then the error {'Use at most 40 characters.'} shows under the field {'Team name'}

  @MC-teams_builder-08
  Scenario: A session that ends while the save runs hands out no result
    When I open the team flow
    And I enter {'Harbor Lights'} in the field {'Team name'}
    And I tap {'Next'}
    And I enter {'We keep the night watch.'} in the field {'Motto'}
    And I tap {'Next'}
    Given the backend holds {'POST /v1/me/teams'}
    And I tap {'Send team'}
    And the app sends {'POST /v1/me/teams'}
    And the session ends elsewhere
    And the backend releases {'POST /v1/me/teams'}
    Then I see {'You are no longer signed in as before'}
    And the flow has not completed
