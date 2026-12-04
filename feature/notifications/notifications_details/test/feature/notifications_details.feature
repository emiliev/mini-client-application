# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: A alert's page
  Notification details and deep-link action. Fans open one alert, see it and
  favourite it.

  Background:
    Given the backend serves {'identity.alerts'}
    And the backend serves {'identity.default'}

  @MC-notifications_details-01 @smoke
  Scenario: The page loads the alert
    When I open alert {590023}
    Then the backend received {'GET /v1/alerts/590023'}
    And I see {'New issue tonight'}
    And I see {'Add to favourites'}

  @MC-notifications_details-02
  Scenario: An unknown alert says so
    When I open alert {591880}
    Then I see {'Alert not found'}

  @MC-notifications_details-03
  Scenario: A failed load offers Retry
    Given the backend fails {'GET /v1/alerts/590023'} with {'server_error'}
    When I open alert {590023}
    Then I see {'The alert could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'New issue tonight'}

  @MC-notifications_details-04
  Scenario: A signed-in reader favourites the alert
    Given I am signed in as {'collector@mini-client.test'}
    When I open alert {590023}
    And I tap {'Add to favourites'}
    Then I see {'Remove from favourites'}
    And the favourite toggle shows {'Remove from favourites'} enabled and on
    And alert {590023} is a favourite of {'collector@mini-client.test'}
    And the app announced {1} change to {'favourites'}

  @MC-notifications_details-05
  Scenario: Backing out of sign-in changes nothing and sends nothing
    When I open alert {590023}
    And I tap {'Add to favourites'}
    And signing in is cancelled
    Then I see {'Add to favourites'}
    And the app was asked to sign in {1} time
    And the backend received {0} requests for {'* /v1/me/favourites/:kind/:id'}

  @MC-notifications_details-06
  Scenario: In German the toggle comes from the German strings
    Given the device locale is {'de'}
    When I open alert {590023}
    Then I see {'Zu Favoriten hinzufügen'}

  @MC-notifications_details-07
  Scenario: Two pages of the same alert agree on the favourite
    Given I am signed in as {'collector@mini-client.test'}
    When I open alert {590023} on two pages
    And I tap {'Add to favourites'} on page {1}
    Then page {2} shows {'Remove from favourites'}
