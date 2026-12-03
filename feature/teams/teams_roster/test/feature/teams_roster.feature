# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: A team's page
  Current and past members. Fans open one team, see it and favourite it.

  Background:
    Given the backend serves {'characters.teams'}
    And the backend serves {'identity.default'}

  @MC-teams_roster-01 @smoke
  Scenario: The page loads the team
    When I open team {300051}
    Then the backend received {'GET /v1/teams/300051'}
    And I see {'Frost Guild'}
    And I see {'Add to favourites'}

  @MC-teams_roster-02
  Scenario: An unknown team says so
    When I open team {306088}
    Then I see {'Team not found'}

  @MC-teams_roster-03
  Scenario: A failed load offers Retry
    Given the backend fails {'GET /v1/teams/300051'} with {'server_error'}
    When I open team {300051}
    Then I see {'The team could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Frost Guild'}

  @MC-teams_roster-04
  Scenario: A signed-in reader favourites the team
    Given I am signed in as {'collector@mini-client.test'}
    When I open team {300051}
    And I tap {'Add to favourites'}
    Then I see {'Remove from favourites'}
    And the favourite toggle shows {'Remove from favourites'} enabled and on
    And team {300051} is a favourite of {'collector@mini-client.test'}
    And the app announced {1} change to {'favourites'}

  @MC-teams_roster-05
  Scenario: Backing out of sign-in changes nothing and sends nothing
    When I open team {300051}
    And I tap {'Add to favourites'}
    And signing in is cancelled
    Then I see {'Add to favourites'}
    And the app was asked to sign in {1} time
    And the backend received {0} requests for {'* /v1/me/favourites/:kind/:id'}

  @MC-teams_roster-06
  Scenario: In German the toggle comes from the German strings
    Given the device locale is {'de'}
    When I open team {300051}
    Then I see {'Zu Favoriten hinzufügen'}

  @MC-teams_roster-07
  Scenario: Two pages of the same team agree on the favourite
    Given I am signed in as {'collector@mini-client.test'}
    When I open team {300051} on two pages
    And I tap {'Add to favourites'} on page {1}
    Then page {2} shows {'Remove from favourites'}
