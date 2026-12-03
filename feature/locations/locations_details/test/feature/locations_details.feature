# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: A location's page
  Location overview and residents. Fans open one location, see it and
  favourite it.

  Background:
    Given the backend serves {'characters.locations'}
    And the backend serves {'identity.default'}

  @MC-locations_details-01 @smoke
  Scenario: The page loads the location
    When I open location {310026}
    Then the backend received {'GET /v1/locations/310026'}
    And I see {'Hollow Crossing'}
    And I see {'Add to favourites'}

  @MC-locations_details-02
  Scenario: An unknown location says so
    When I open location {313643}
    Then I see {'Location not found'}

  @MC-locations_details-03
  Scenario: A failed load offers Retry
    Given the backend fails {'GET /v1/locations/310026'} with {'server_error'}
    When I open location {310026}
    Then I see {'The location could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Hollow Crossing'}

  @MC-locations_details-04
  Scenario: A signed-in reader favourites the location
    Given I am signed in as {'collector@mini-client.test'}
    When I open location {310026}
    And I tap {'Add to favourites'}
    Then I see {'Remove from favourites'}
    And the favourite toggle shows {'Remove from favourites'} enabled and on
    And location {310026} is a favourite of {'collector@mini-client.test'}
    And the app announced {1} change to {'favourites'}

  @MC-locations_details-05
  Scenario: Backing out of sign-in changes nothing and sends nothing
    When I open location {310026}
    And I tap {'Add to favourites'}
    And signing in is cancelled
    Then I see {'Add to favourites'}
    And the app was asked to sign in {1} time
    And the backend received {0} requests for {'* /v1/me/favourites/:kind/:id'}

  @MC-locations_details-06
  Scenario: In German the toggle comes from the German strings
    Given the device locale is {'de'}
    When I open location {310026}
    Then I see {'Zu Favoriten hinzufügen'}

  @MC-locations_details-07
  Scenario: Two pages of the same location agree on the favourite
    Given I am signed in as {'collector@mini-client.test'}
    When I open location {310026} on two pages
    And I tap {'Add to favourites'} on page {1}
    Then page {2} shows {'Remove from favourites'}
