# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse runs
  Recommendations feed with feedback. Fans page through the runs, preview one
  and open it.

  Background:
    Given the backend serves {'comics.runs'}

  @MC-discovery_recommendations-01 @smoke
  Scenario: The first page lists 24 runs in title order
    When I open the runs list
    Then I see {'Recommended for you'}
    And the backend received {'GET /v1/runs?offset=0&limit=24'}
    And I see the first {24} runs in title order with their bundled art

  @MC-discovery_recommendations-02
  Scenario: Scrolling loads the next page once
    When I open the runs list
    And I scroll the runs list until the next page loads
    Then the backend received {1} requests for {'GET /v1/runs?offset=24&limit=24'}
    And the runs list shows {48} runs

  @MC-discovery_recommendations-03
  Scenario: The preview hands over to the app exactly once
    When I open the runs list
    And I tap {'Lanternfall Chronicles'}
    Then I see the run preview for {'Lanternfall Chronicles'}
    When I tap {'Open details'}
    Then the app was asked to open run {'Lanternfall Chronicles'}

  @MC-discovery_recommendations-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the runs list
    And I scroll the runs list until I see {'Lanternmoor Tales'}
    And I tap {'Lanternmoor Tales'}
    When I swipe back
    Then I don't see the run preview
    And the runs list keeps its scroll position

  @MC-discovery_recommendations-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/runs'} with {'server_error'}
    When I open the runs list
    Then I see {'Runs could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Lanternfall Adventures'}

  @MC-discovery_recommendations-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the runs list
    And I tap {'Lanternfall Chronicles'}
    Then I see {'Details öffnen'}

  @MC-discovery_recommendations-08
  Scenario Outline: Tapping a run previews that run
    When I open the runs list
    And I tap {<tap>}
    Then I see the run preview for {<expect>}

    Examples:
      | tap                      | expect                   |
      | 'Lanternfall Diaries'    | 'Lanternfall Diaries'    |
      | 'Lanternfall Adventures' | 'Lanternfall Adventures' |
