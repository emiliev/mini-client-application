# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: A issue's page
  Characters appearing in a comic. Fans open one issue, see it and favourite
  it.

  Background:
    Given the backend serves {'comics.issues'}
    And the backend serves {'identity.default'}

  @MC-comics_cast-01 @smoke
  Scenario: The page loads the issue
    When I open issue {390008}
    Then the backend received {'GET /v1/issues/390008'}
    And I see {'Ashgrove #6'}
    And I see {'Add to favourites'}

  @MC-comics_cast-02
  Scenario: An unknown issue says so
    When I open issue {395952}
    Then I see {'Issue not found'}

  @MC-comics_cast-03
  Scenario: A failed load offers Retry
    Given the backend fails {'GET /v1/issues/390008'} with {'server_error'}
    When I open issue {390008}
    Then I see {'The issue could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Ashgrove #6'}

  @MC-comics_cast-04
  Scenario: A signed-in reader favourites the issue
    Given I am signed in as {'collector@mini-client.test'}
    When I open issue {390008}
    And I tap {'Add to favourites'}
    Then I see {'Remove from favourites'}
    And the favourite toggle shows {'Remove from favourites'} enabled and on
    And issue {390008} is a favourite of {'collector@mini-client.test'}
    And the app announced {1} change to {'favourites'}

  @MC-comics_cast-05
  Scenario: Backing out of sign-in changes nothing and sends nothing
    When I open issue {390008}
    And I tap {'Add to favourites'}
    And signing in is cancelled
    Then I see {'Add to favourites'}
    And the app was asked to sign in {1} time
    And the backend received {0} requests for {'* /v1/me/favourites/:kind/:id'}

  @MC-comics_cast-06
  Scenario: In German the toggle comes from the German strings
    Given the device locale is {'de'}
    When I open issue {390008}
    Then I see {'Zu Favoriten hinzufügen'}
