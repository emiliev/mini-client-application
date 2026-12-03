# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse visits
  Recently viewed. Fans page through the visits, preview one and open it.

  Background:
    Given the backend serves {'library.visits'}

  @MC-library_history-01 @smoke
  Scenario: The first page lists 24 visits in title order
    When I open the visits list
    Then I see {'Recently viewed'}
    And the backend received {'GET /v1/visits?offset=0&limit=24'}
    And I see the first {24} visits in title order with their bundled art

  @MC-library_history-02
  Scenario: Scrolling loads the next page once
    When I open the visits list
    And I scroll the visits list until the next page loads
    Then the backend received {1} requests for {'GET /v1/visits?offset=24&limit=24'}
    And the visits list shows {48} visits

  @MC-library_history-03
  Scenario: The preview hands over to the app exactly once
    When I open the visits list
    And I tap {'Cloudgate page 2'}
    Then I see the visit preview for {'Cloudgate page 2'}
    When I tap {'Open details'}
    Then the app was asked to open visit {'Cloudgate page 2'}

  @MC-library_history-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the visits list
    And I scroll the visits list until I see {'Foxglove page 3'}
    And I tap {'Foxglove page 3'}
    When I swipe back
    Then I don't see the visit preview
    And the visits list keeps its scroll position

  @MC-library_history-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/visits'} with {'server_error'}
    When I open the visits list
    Then I see {'Visits could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Cloudgate page 1'}

  @MC-library_history-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the visits list
    And I tap {'Cloudgate page 2'}
    Then I see {'Details öffnen'}

  @MC-library_history-08
  Scenario Outline: Tapping a visit previews that visit
    When I open the visits list
    And I tap {<tap>}
    Then I see the visit preview for {<expect>}

    Examples:
      | tap                | expect             |
      | 'Cloudgate page 1' | 'Cloudgate page 1' |
      | 'Cloudgate page 2' | 'Cloudgate page 2' |
