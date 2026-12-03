# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: A story's page
  Story summary and appearances. Fans open one story, see it and favourite it.

  Background:
    Given the backend serves {'comics.stories'}
    And the backend serves {'identity.default'}

  @MC-stories_details-01 @smoke
  Scenario: The page loads the story
    When I open story {430027}
    Then the backend received {'GET /v1/stories/430027'}
    And I see {'Midnight Echo'}
    And I see {'Add to favourites'}

  @MC-stories_details-02
  Scenario: An unknown story says so
    When I open story {431838}
    Then I see {'Story not found'}

  @MC-stories_details-03
  Scenario: A failed load offers Retry
    Given the backend fails {'GET /v1/stories/430027'} with {'server_error'}
    When I open story {430027}
    Then I see {'The story could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Midnight Echo'}

  @MC-stories_details-04
  Scenario: A signed-in reader favourites the story
    Given I am signed in as {'reader@mini-client.test'}
    When I open story {430027}
    And I tap {'Add to favourites'}
    Then I see {'Remove from favourites'}
    And the favourite toggle shows {'Remove from favourites'} enabled and on
    And story {430027} is a favourite of {'reader@mini-client.test'}
    And the app announced {1} change to {'favourites'}

  @MC-stories_details-05
  Scenario: Backing out of sign-in changes nothing and sends nothing
    When I open story {430027}
    And I tap {'Add to favourites'}
    And signing in is cancelled
    Then I see {'Add to favourites'}
    And the app was asked to sign in {1} time
    And the backend received {0} requests for {'* /v1/me/favourites/:kind/:id'}

  @MC-stories_details-06
  Scenario: In German the toggle comes from the German strings
    Given the device locale is {'de'}
    When I open story {430027}
    Then I see {'Zu Favoriten hinzufügen'}
