# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: A service's page
  Maintenance / forced-update / degraded-service screens. Fans open one
  service, see it and favourite it.

  Background:
    Given the backend serves {'platform.services'}
    And the backend serves {'identity.default'}

  @MC-system_status-01 @smoke
  Scenario: The page loads the service
    When I open service {620019}
    Then the backend received {'GET /v1/services/620019'}
    And I see {'Library index'}
    And I see {'Add to favourites'}

  @MC-system_status-02
  Scenario: An unknown service says so
    When I open service {628138}
    Then I see {'Service not found'}

  @MC-system_status-03
  Scenario: A failed load offers Retry
    Given the backend fails {'GET /v1/services/620019'} with {'server_error'}
    When I open service {620019}
    Then I see {'The service could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Library index'}

  @MC-system_status-04
  Scenario: A signed-in reader favourites the service
    Given I am signed in as {'collector@mini-client.test'}
    When I open service {620019}
    And I tap {'Add to favourites'}
    Then I see {'Remove from favourites'}
    And the favourite toggle shows {'Remove from favourites'} enabled and on
    And service {620019} is a favourite of {'collector@mini-client.test'}
    And the app announced {1} change to {'favourites'}

  @MC-system_status-05
  Scenario: Backing out of sign-in changes nothing and sends nothing
    When I open service {620019}
    And I tap {'Add to favourites'}
    And signing in is cancelled
    Then I see {'Add to favourites'}
    And the app was asked to sign in {1} time
    And the backend received {0} requests for {'* /v1/me/favourites/:kind/:id'}

  @MC-system_status-06
  Scenario: In German the toggle comes from the German strings
    Given the device locale is {'de'}
    When I open service {620019}
    Then I see {'Zu Favoriten hinzufügen'}

  @MC-system_status-07
  Scenario: Two pages of the same service agree on the favourite
    Given I am signed in as {'collector@mini-client.test'}
    When I open service {620019} on two pages
    And I tap {'Add to favourites'} on page {1}
    Then page {2} shows {'Remove from favourites'}
