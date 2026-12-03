# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse events
  Crossover events catalogue. Fans page through the events, preview one and
  open it.

  Background:
    Given the backend serves {'events.events'}

  @MC-events_list-01 @smoke
  Scenario: The first page lists 24 events in name order
    When I open the events list
    Then I see {'Events'}
    And the backend received {'GET /v1/events?offset=0&limit=24'}
    And I see the first {24} events in name order with their bundled art

  @MC-events_list-02
  Scenario: Scrolling loads the next page once
    When I open the events list
    And I scroll the events list until the next page loads
    Then the backend received {1} requests for {'GET /v1/events?offset=24&limit=24'}
    And the events list shows {48} events

  @MC-events_list-03
  Scenario: The preview hands over to the app exactly once
    When I open the events list
    And I tap {'Ashen Harvest'}
    Then I see the event preview for {'Ashen Harvest'}
    When I tap {'Open details'}
    Then the app was asked to open event {'Ashen Harvest'}

  @MC-events_list-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the events list
    And I scroll the events list until I see {'Gilded Convergence'}
    And I tap {'Gilded Convergence'}
    When I swipe back
    Then I don't see the event preview
    And the events list keeps its scroll position

  @MC-events_list-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/events'} with {'server_error'}
    When I open the events list
    Then I see {'Events could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Ashen Accord'}

  @MC-events_list-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the events list
    And I tap {'Ashen Harvest'}
    Then I see {'Details öffnen'}

  @MC-events_list-08
  Scenario Outline: Tapping a event previews that event
    When I open the events list
    And I tap {<tap>}
    Then I see the event preview for {<expect>}

    Examples:
      | tap                 | expect              |
      | 'Ashen Accord'      | 'Ashen Accord'      |
      | 'Ashen Convergence' | 'Ashen Convergence' |
