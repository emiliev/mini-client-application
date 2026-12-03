# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse locations
  Locations directory. Fans page through the locations, preview one and open
  it.

  Background:
    Given the backend serves {'characters.locations'}

  @MC-locations_list-01 @smoke
  Scenario: The first page lists 24 locations in name order
    When I open the locations list
    Then I see {'Locations'}
    And the backend received {'GET /v1/locations?offset=0&limit=24'}
    And I see the first {24} locations in name order with their bundled art

  @MC-locations_list-02
  Scenario: Scrolling loads the next page once
    When I open the locations list
    And I scroll the locations list until the next page loads
    Then the backend received {1} requests for {'GET /v1/locations?offset=24&limit=24'}
    And the locations list shows {48} locations

  @MC-locations_list-03
  Scenario: The preview hands over to the app exactly once
    When I open the locations list
    And I tap {'Ashen Bay'}
    Then I see the location preview for {'Ashen Bay'}
    When I tap {'Open details'}
    Then the app was asked to open location {'Ashen Bay'}

  @MC-locations_list-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the locations list
    And I scroll the locations list until I see {'Hollow Crossing'}
    And I tap {'Hollow Crossing'}
    When I swipe back
    Then I don't see the location preview
    And the locations list keeps its scroll position

  @MC-locations_list-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/locations'} with {'server_error'}
    When I open the locations list
    Then I see {'Locations could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Ashen Bay'}

  @MC-locations_list-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the locations list
    And I tap {'Ashen Bay'}
    Then I see {'Details öffnen'}

  @MC-locations_list-08
  Scenario Outline: Tapping a location previews that location
    When I open the locations list
    And I tap {<tap>}
    Then I see the location preview for {<expect>}

    Examples:
      | tap             | expect          |
      | 'Ashen Heights' | 'Ashen Heights' |
      | 'Ashen Bay'     | 'Ashen Bay'     |
