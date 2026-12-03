# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: A avatar's page
  Choose an avatar from bundled art; completes with a choice. Fans open one
  avatar, see it and favourite it.

  Background:
    Given the backend serves {'identity.avatars'}
    And the backend serves {'identity.default'}

  @MC-profile_avatar_picker-01 @smoke
  Scenario: The page loads the avatar
    When I open avatar {520029}
    Then the backend received {'GET /v1/avatars/520029'}
    And I see {'Jade Owl'}
    And I see {'Add to favourites'}

  @MC-profile_avatar_picker-02
  Scenario: An unknown avatar says so
    When I open avatar {522706}
    Then I see {'Avatar not found'}

  @MC-profile_avatar_picker-03
  Scenario: A failed load offers Retry
    Given the backend fails {'GET /v1/avatars/520029'} with {'server_error'}
    When I open avatar {520029}
    Then I see {'The avatar could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Jade Owl'}

  @MC-profile_avatar_picker-04
  Scenario: A signed-in reader favourites the avatar
    Given I am signed in as {'collector@mini-client.test'}
    When I open avatar {520029}
    And I tap {'Add to favourites'}
    Then I see {'Remove from favourites'}
    And the favourite toggle shows {'Remove from favourites'} enabled and on
    And avatar {520029} is a favourite of {'collector@mini-client.test'}
    And the app announced {1} change to {'favourites'}

  @MC-profile_avatar_picker-05
  Scenario: Backing out of sign-in changes nothing and sends nothing
    When I open avatar {520029}
    And I tap {'Add to favourites'}
    And signing in is cancelled
    Then I see {'Add to favourites'}
    And the app was asked to sign in {1} time
    And the backend received {0} requests for {'* /v1/me/favourites/:kind/:id'}

  @MC-profile_avatar_picker-06
  Scenario: In German the toggle comes from the German strings
    Given the device locale is {'de'}
    When I open avatar {520029}
    Then I see {'Zu Favoriten hinzufügen'}

  @MC-profile_avatar_picker-07
  Scenario: Two pages of the same avatar agree on the favourite
    Given I am signed in as {'collector@mini-client.test'}
    When I open avatar {520029} on two pages
    And I tap {'Add to favourites'} on page {1}
    Then page {2} shows {'Remove from favourites'}
