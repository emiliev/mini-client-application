# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: A creator's page
  Creator profile and roles. Fans open one creator, see it and favourite it.

  Background:
    Given the backend serves {'comics.creators'}
    And the backend serves {'identity.default'}

  @MC-creators_details-01 @smoke
  Scenario: The page loads the creator
    When I open creator {320059}
    Then the backend received {'GET /v1/creators/320059'}
    And I see {'Bruno Rowntree'}
    And I see {'Add to favourites'}

  @MC-creators_details-02
  Scenario: An unknown creator says so
    When I open creator {326827}
    Then I see {'Creator not found'}

  @MC-creators_details-03
  Scenario: A failed load offers Retry
    Given the backend fails {'GET /v1/creators/320059'} with {'server_error'}
    When I open creator {320059}
    Then I see {'The creator could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Bruno Rowntree'}

  @MC-creators_details-04
  Scenario: A signed-in reader favourites the creator
    Given I am signed in as {'collector@mini-client.test'}
    When I open creator {320059}
    And I tap {'Add to favourites'}
    Then I see {'Remove from favourites'}
    And the favourite toggle shows {'Remove from favourites'} enabled and on
    And creator {320059} is a favourite of {'collector@mini-client.test'}
    And the app announced {1} change to {'favourites'}

  @MC-creators_details-05
  Scenario: Backing out of sign-in changes nothing and sends nothing
    When I open creator {320059}
    And I tap {'Add to favourites'}
    And signing in is cancelled
    Then I see {'Add to favourites'}
    And the app was asked to sign in {1} time
    And the backend received {0} requests for {'* /v1/me/favourites/:kind/:id'}

  @MC-creators_details-06
  Scenario: In German the toggle comes from the German strings
    Given the device locale is {'de'}
    When I open creator {320059}
    Then I see {'Zu Favoriten hinzufügen'}

  @MC-creators_details-07
  Scenario: Two pages of the same creator agree on the favourite
    Given I am signed in as {'collector@mini-client.test'}
    When I open creator {320059} on two pages
    And I tap {'Add to favourites'} on page {1}
    Then page {2} shows {'Remove from favourites'}
