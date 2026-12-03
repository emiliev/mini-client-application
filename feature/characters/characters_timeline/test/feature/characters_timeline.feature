# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: A moment's page
  Key moments of one character in chronological order. Fans open one moment,
  see it and favourite it.

  Background:
    Given the backend serves {'characters.moments'}
    And the backend serves {'identity.default'}

  @MC-characters_timeline-01 @smoke
  Scenario: The page loads the moment
    When I open moment {370000}
    Then the backend received {'GET /v1/moments/370000'}
    And I see {'The Bridge Bargain'}
    And I see {'Add to favourites'}

  @MC-characters_timeline-02
  Scenario: An unknown moment says so
    When I open moment {379665}
    Then I see {'Moment not found'}

  @MC-characters_timeline-03
  Scenario: A failed load offers Retry
    Given the backend fails {'GET /v1/moments/370000'} with {'server_error'}
    When I open moment {370000}
    Then I see {'The moment could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'The Bridge Bargain'}

  @MC-characters_timeline-04
  Scenario: A signed-in reader favourites the moment
    Given I am signed in as {'collector@mini-client.test'}
    When I open moment {370000}
    And I tap {'Add to favourites'}
    Then I see {'Remove from favourites'}
    And the favourite toggle shows {'Remove from favourites'} enabled and on
    And moment {370000} is a favourite of {'collector@mini-client.test'}
    And the app announced {1} change to {'favourites'}

  @MC-characters_timeline-05
  Scenario: Backing out of sign-in changes nothing and sends nothing
    When I open moment {370000}
    And I tap {'Add to favourites'}
    And signing in is cancelled
    Then I see {'Add to favourites'}
    And the app was asked to sign in {1} time
    And the backend received {0} requests for {'* /v1/me/favourites/:kind/:id'}

  @MC-characters_timeline-06
  Scenario: In German the toggle comes from the German strings
    Given the device locale is {'de'}
    When I open moment {370000}
    Then I see {'Zu Favoriten hinzufügen'}

  @MC-characters_timeline-07
  Scenario: Two pages of the same moment agree on the favourite
    Given I am signed in as {'collector@mini-client.test'}
    When I open moment {370000} on two pages
    And I tap {'Add to favourites'} on page {1}
    Then page {2} shows {'Remove from favourites'}
