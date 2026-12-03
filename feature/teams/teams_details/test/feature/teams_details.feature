# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: A team's page
  Team overview, base, history. Fans open one team, see it and favourite it.

  Background:
    Given the backend serves {'characters.teams'}
    And the backend serves {'identity.default'}

  @MC-teams_details-01 @smoke
  Scenario: The page loads the team
    When I open team {300014}
    Then the backend received {'GET /v1/teams/300014'}
    And I see {'Brass Wardens'}
    And I see {'Add to favourites'}

  @MC-teams_details-02
  Scenario: An unknown team says so
    When I open team {301220}
    Then I see {'Team not found'}

  @MC-teams_details-03
  Scenario: A failed load offers Retry
    Given the backend fails {'GET /v1/teams/300014'} with {'server_error'}
    When I open team {300014}
    Then I see {'The team could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Brass Wardens'}

  @MC-teams_details-04
  Scenario: A signed-in reader favourites the team
    Given I am signed in as {'collector@mini-client.test'}
    When I open team {300014}
    And I tap {'Add to favourites'}
    Then I see {'Remove from favourites'}
    And the favourite toggle shows {'Remove from favourites'} enabled and on
    And team {300014} is a favourite of {'collector@mini-client.test'}
    And the app announced {1} change to {'favourites'}

  @MC-teams_details-05
  Scenario: Backing out of sign-in changes nothing and sends nothing
    When I open team {300014}
    And I tap {'Add to favourites'}
    And signing in is cancelled
    Then I see {'Add to favourites'}
    And the app was asked to sign in {1} time
    And the backend received {0} requests for {'* /v1/me/favourites/:kind/:id'}

  @MC-teams_details-06
  Scenario: In German the toggle comes from the German strings
    Given the device locale is {'de'}
    When I open team {300014}
    Then I see {'Zu Favoriten hinzufügen'}
