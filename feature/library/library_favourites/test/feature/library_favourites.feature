# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse favourites
  Favourites across entity types. Fans page through the favourites, preview
  one and open it.

  Background:
    Given the backend serves {'library.favourites'}

  @MC-library_favourites-01 @smoke
  Scenario: The first page lists 20 favourites in title order
    When I open the favourites list
    Then I see {'Favourites'}
    And the backend received {'GET /v1/favourites?offset=0&limit=20'}
    And I see the first {20} favourites in title order with their bundled art

  @MC-library_favourites-02
  Scenario: Scrolling loads the next page once
    When I open the favourites list
    And I scroll the favourites list until the next page loads
    Then the backend received {1} requests for {'GET /v1/favourites?offset=20&limit=20'}
    And the favourites list shows {40} favourites

  @MC-library_favourites-03
  Scenario: The preview hands over to the app exactly once
    When I open the favourites list
    And I tap {'Amber Legend'}
    Then I see the favourite preview for {'Amber Legend'}
    When I tap {'Open details'}
    Then the app was asked to open favourite {'Amber Legend'}

  @MC-library_favourites-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the favourites list
    And I scroll the favourites list until I see {'Dusk Signal'}
    And I tap {'Dusk Signal'}
    When I swipe back
    Then I don't see the favourite preview
    And the favourites list keeps its scroll position

  @MC-library_favourites-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/favourites'} with {'server_error'}
    When I open the favourites list
    Then I see {'Favourites could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Amber Ballad'}

  @MC-library_favourites-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the favourites list
    And I tap {'Amber Legend'}
    Then I see {'Details öffnen'}

  @MC-library_favourites-08
  Scenario Outline: Tapping a favourite previews that favourite
    When I open the favourites list
    And I tap {<tap>}
    Then I see the favourite preview for {<expect>}

    Examples:
      | tap               | expect            |
      | 'Amber Legend'    | 'Amber Legend'    |
      | 'Amber Chronicle' | 'Amber Chronicle' |
