# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse stories
  Stories catalogue. Fans page through the stories, preview one and open it.

  Background:
    Given the backend serves {'comics.stories'}

  @MC-stories_list-01 @smoke
  Scenario: The first page lists 20 stories in title order
    When I open the stories list
    Then I see {'Stories'}
    And the backend received {'GET /v1/stories?offset=0&limit=20'}
    And I see the first {20} stories in title order with their bundled art

  @MC-stories_list-02
  Scenario: Scrolling loads the next page once
    When I open the stories list
    And I scroll the stories list until the next page loads
    Then the backend received {1} requests for {'GET /v1/stories?offset=20&limit=20'}
    And the stories list shows {40} stories

  @MC-stories_list-03
  Scenario: The preview hands over to the app exactly once
    When I open the stories list
    And I tap {'Hollow Echo'}
    Then I see the story preview for {'Hollow Echo'}
    When I tap {'Open details'}
    Then the app was asked to open story {'Hollow Echo'}

  @MC-stories_list-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the stories list
    And I scroll the stories list until I see {'Midnight Crossing'}
    And I tap {'Midnight Crossing'}
    When I swipe back
    Then I don't see the story preview
    And the stories list keeps its scroll position

  @MC-stories_list-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/stories'} with {'server_error'}
    When I open the stories list
    Then I see {'Stories could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Hollow Bargain'}

  @MC-stories_list-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the stories list
    And I tap {'Hollow Echo'}
    Then I see {'Details öffnen'}

  @MC-stories_list-08
  Scenario Outline: Tapping a story previews that story
    When I open the stories list
    And I tap {<tap>}
    Then I see the story preview for {<expect>}

    Examples:
      | tap              | expect           |
      | 'Hollow Debt'    | 'Hollow Debt'    |
      | 'Hollow Bargain' | 'Hollow Bargain' |
