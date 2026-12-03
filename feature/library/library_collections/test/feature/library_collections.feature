# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse volumes
  Owned-comics collection with offline availability. Fans page through the
  volumes, preview one and open it.

  Background:
    Given the backend serves {'library.volumes'}

  @MC-library_collections-01 @smoke
  Scenario: The first page lists 20 volumes in title order
    When I open the volumes list
    Then I see {'My collection'}
    And the backend received {'GET /v1/volumes?offset=0&limit=20'}
    And I see the first {20} volumes in title order with their bundled art

  @MC-library_collections-02
  Scenario: Scrolling loads the next page once
    When I open the volumes list
    And I scroll the volumes list until the next page loads
    Then the backend received {1} requests for {'GET /v1/volumes?offset=20&limit=20'}
    And the volumes list shows {40} volumes

  @MC-library_collections-03
  Scenario: The preview hands over to the app exactly once
    When I open the volumes list
    And I tap {'Ashgrove Vol. 1'}
    Then I see the volume preview for {'Ashgrove Vol. 1'}
    When I tap {'Open details'}
    Then the app was asked to open volume {'Ashgrove Vol. 1'}

  @MC-library_collections-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the volumes list
    And I scroll the volumes list until I see {'Driftwood Vol. 8'}
    And I tap {'Driftwood Vol. 8'}
    When I swipe back
    Then I don't see the volume preview
    And the volumes list keeps its scroll position

  @MC-library_collections-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/volumes'} with {'server_error'}
    When I open the volumes list
    Then I see {'Volumes could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Ashgrove Vol. 1'}

  @MC-library_collections-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the volumes list
    And I tap {'Ashgrove Vol. 1'}
    Then I see {'Details öffnen'}

  @MC-library_collections-08
  Scenario Outline: Tapping a volume previews that volume
    When I open the volumes list
    And I tap {<tap>}
    Then I see the volume preview for {<expect>}

    Examples:
      | tap               | expect            |
      | 'Ashgrove Vol. 1' | 'Ashgrove Vol. 1' |
      | 'Ashgrove Vol. 2' | 'Ashgrove Vol. 2' |
