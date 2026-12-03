# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: A event's page
  Characters and teams taking part in an event. Fans open one event, see it
  and favourite it.

  Background:
    Given the backend serves {'events.events'}
    And the backend serves {'identity.default'}

  @MC-events_participants-01 @smoke
  Scenario: The page loads the event
    When I open event {340039}
    Then the backend received {'GET /v1/events/340039'}
    And I see {'Cobalt Unraveling'}
    And I see {'Add to favourites'}

  @MC-events_participants-02
  Scenario: An unknown event says so
    When I open event {347684}
    Then I see {'Event not found'}

  @MC-events_participants-03
  Scenario: A failed load offers Retry
    Given the backend fails {'GET /v1/events/340039'} with {'server_error'}
    When I open event {340039}
    Then I see {'The event could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Cobalt Unraveling'}

  @MC-events_participants-04
  Scenario: A signed-in reader favourites the event
    Given I am signed in as {'reader@mini-client.test'}
    When I open event {340039}
    And I tap {'Add to favourites'}
    Then I see {'Remove from favourites'}
    And the favourite toggle shows {'Remove from favourites'} enabled and on
    And event {340039} is a favourite of {'reader@mini-client.test'}
    And the app announced {1} change to {'favourites'}

  @MC-events_participants-05
  Scenario: Backing out of sign-in changes nothing and sends nothing
    When I open event {340039}
    And I tap {'Add to favourites'}
    And signing in is cancelled
    Then I see {'Add to favourites'}
    And the app was asked to sign in {1} time
    And the backend received {0} requests for {'* /v1/me/favourites/:kind/:id'}

  @MC-events_participants-06
  Scenario: In German the toggle comes from the German strings
    Given the device locale is {'de'}
    When I open event {340039}
    Then I see {'Zu Favoriten hinzufügen'}

  @MC-events_participants-07
  Scenario: Two pages of the same event agree on the favourite
    Given I am signed in as {'reader@mini-client.test'}
    When I open event {340039} on two pages
    And I tap {'Add to favourites'} on page {1}
    Then page {2} shows {'Remove from favourites'}
