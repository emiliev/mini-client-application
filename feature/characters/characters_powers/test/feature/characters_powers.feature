# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: A power's page
  Powers and abilities breakdown with stat bars. Fans open one power, see it
  and favourite it.

  Background:
    Given the backend serves {'characters.powers'}
    And the backend serves {'identity.default'}

  @MC-characters_powers-01 @smoke
  Scenario: The page loads the power
    When I open power {360008}
    Then the backend received {'GET /v1/powers/360008'}
    And I see {'Ember Bending'}
    And I see {'Add to favourites'}

  @MC-characters_powers-02
  Scenario: An unknown power says so
    When I open power {364679}
    Then I see {'Power not found'}

  @MC-characters_powers-03
  Scenario: A failed load offers Retry
    Given the backend fails {'GET /v1/powers/360008'} with {'server_error'}
    When I open power {360008}
    Then I see {'The power could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Ember Bending'}

  @MC-characters_powers-04
  Scenario: A signed-in reader favourites the power
    Given I am signed in as {'reader@mini-client.test'}
    When I open power {360008}
    And I tap {'Add to favourites'}
    Then I see {'Remove from favourites'}
    And the favourite toggle shows {'Remove from favourites'} enabled and on
    And power {360008} is a favourite of {'reader@mini-client.test'}
    And the app announced {1} change to {'favourites'}

  @MC-characters_powers-05
  Scenario: Backing out of sign-in changes nothing and sends nothing
    When I open power {360008}
    And I tap {'Add to favourites'}
    And signing in is cancelled
    Then I see {'Add to favourites'}
    And the app was asked to sign in {1} time
    And the backend received {0} requests for {'* /v1/me/favourites/:kind/:id'}

  @MC-characters_powers-06
  Scenario: In German the toggle comes from the German strings
    Given the device locale is {'de'}
    When I open power {360008}
    Then I see {'Zu Favoriten hinzufügen'}

  @MC-characters_powers-07
  Scenario: Two pages of the same power agree on the favourite
    Given I am signed in as {'reader@mini-client.test'}
    When I open power {360008} on two pages
    And I tap {'Add to favourites'} on page {1}
    Then page {2} shows {'Remove from favourites'}
