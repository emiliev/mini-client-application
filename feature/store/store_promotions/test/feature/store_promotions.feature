# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse promotions
  Active promotions. Fans page through the promotions, preview one and open
  it.

  Background:
    Given the backend serves {'commerce.promotions'}

  @MC-store_promotions-01 @smoke
  Scenario: The first page lists 24 promotions in name order
    When I open the promotions list
    Then I see {'Promotions'}
    And the backend received {'GET /v1/promotions?offset=0&limit=24'}
    And I see the first {24} promotions in name order with their bundled art

  @MC-store_promotions-02
  Scenario: Scrolling loads the next page once
    When I open the promotions list
    And I scroll the promotions list until the next page loads
    Then the backend received {1} requests for {'GET /v1/promotions?offset=24&limit=24'}
    And the promotions list shows {48} promotions

  @MC-store_promotions-03
  Scenario: The preview hands over to the app exactly once
    When I open the promotions list
    And I tap {'Autumn Clearance'}
    Then I see the promotion preview for {'Autumn Clearance'}
    When I tap {'Open details'}
    Then the app was asked to open promotion {'Autumn Clearance'}

  @MC-store_promotions-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the promotions list
    And I scroll the promotions list until I see {'Midnight Markdown'}
    And I tap {'Midnight Markdown'}
    When I swipe back
    Then I don't see the promotion preview
    And the promotions list keeps its scroll position

  @MC-store_promotions-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/promotions'} with {'server_error'}
    When I open the promotions list
    Then I see {'Promotions could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Autumn Bonus Week'}

  @MC-store_promotions-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the promotions list
    And I tap {'Autumn Clearance'}
    Then I see {'Details öffnen'}

  @MC-store_promotions-08
  Scenario Outline: Tapping a promotion previews that promotion
    When I open the promotions list
    And I tap {<tap>}
    Then I see the promotion preview for {<expect>}

    Examples:
      | tap                    | expect                 |
      | 'Autumn Double Points' | 'Autumn Double Points' |
      | 'Autumn Clearance'     | 'Autumn Clearance'     |
