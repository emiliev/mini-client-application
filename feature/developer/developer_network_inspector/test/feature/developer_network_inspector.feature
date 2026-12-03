# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse requests
  Live request log from `NetworkDiagnostics`. Fans page through the requests,
  preview one and open it.

  Background:
    Given the backend serves {'platform.requests'}

  @MC-developer_network_inspector-01 @smoke
  Scenario: The first page lists 24 requests in name order
    When I open the requests list
    Then I see {'Network inspector'}
    And the backend received {'GET /v1/requests?offset=0&limit=24'}
    And I see the first {24} requests in name order with their bundled art

  @MC-developer_network_inspector-02
  Scenario: Scrolling loads the next page once
    When I open the requests list
    And I scroll the requests list until the next page loads
    Then the backend received {1} requests for {'GET /v1/requests?offset=24&limit=24'}
    And the requests list shows {48} requests

  @MC-developer_network_inspector-03
  Scenario: The preview hands over to the app exactly once
    When I open the requests list
    And I tap {'DELETE /v1/characters'}
    Then I see the request preview for {'DELETE /v1/characters'}
    When I tap {'Open details'}
    Then the app was asked to open request {'DELETE /v1/characters'}

  @MC-developer_network_inspector-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the requests list
    And I scroll the requests list until I see {'OPTIONS /v1/comics'}
    And I tap {'OPTIONS /v1/comics'}
    When I swipe back
    Then I don't see the request preview
    And the requests list keeps its scroll position

  @MC-developer_network_inspector-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/requests'} with {'server_error'}
    When I open the requests list
    Then I see {'Requests could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'DELETE /v1/characters'}

  @MC-developer_network_inspector-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the requests list
    And I tap {'DELETE /v1/characters'}
    Then I see {'Details öffnen'}

  @MC-developer_network_inspector-08
  Scenario Outline: Tapping a request previews that request
    When I open the requests list
    And I tap {<tap>}
    Then I see the request preview for {<expect>}

    Examples:
      | tap                     | expect                  |
      | 'DELETE /v1/characters' | 'DELETE /v1/characters' |
      | 'DELETE /v1/events'     | 'DELETE /v1/events'     |
