# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse arcs
  Story arcs grouped across comics. Fans page through the arcs, preview one
  and open it.

  Background:
    Given the backend serves {'comics.arcs'}

  @MC-stories_arcs-01 @smoke
  Scenario: The first page lists 20 arcs in name order
    When I open the arcs list
    Then I see {'Story arcs'}
    And the backend received {'GET /v1/arcs?offset=0&limit=20'}
    And I see the first {20} arcs in name order with their bundled art

  @MC-stories_arcs-02
  Scenario: Scrolling loads the next page once
    When I open the arcs list
    And I scroll the arcs list until the next page loads
    Then the backend received {1} requests for {'GET /v1/arcs?offset=20&limit=20'}
    And the arcs list shows {40} arcs

  @MC-stories_arcs-03
  Scenario: The preview hands over to the app exactly once
    When I open the arcs list
    And I tap {'Ashen Chapter'}
    Then I see the arc preview for {'Ashen Chapter'}
    When I tap {'Open details'}
    Then the app was asked to open arc {'Ashen Chapter'}

  @MC-stories_arcs-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the arcs list
    And I scroll the arcs list until I see {'Endless Run'}
    And I tap {'Endless Run'}
    When I swipe back
    Then I don't see the arc preview
    And the arcs list keeps its scroll position

  @MC-stories_arcs-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/arcs'} with {'server_error'}
    When I open the arcs list
    Then I see {'Arcs could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Ashen Arc'}

  @MC-stories_arcs-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the arcs list
    And I tap {'Ashen Chapter'}
    Then I see {'Details öffnen'}

  @MC-stories_arcs-08
  Scenario Outline: Tapping a arc previews that arc
    When I open the arcs list
    And I tap {<tap>}
    Then I see the arc preview for {<expect>}

    Examples:
      | tap             | expect          |
      | 'Ashen Chapter' | 'Ashen Chapter' |
      | 'Ashen Cycle'   | 'Ashen Cycle'   |
