# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse purchases
  Order history. Fans page through the purchases, preview one and open it.

  Background:
    Given the backend serves {'commerce.purchases'}

  @MC-store_orders-01 @smoke
  Scenario: The first page lists 24 purchases in reference order
    When I open the purchases list
    Then I see {'My orders'}
    And the backend received {'GET /v1/purchases?offset=0&limit=24'}
    And I see the first {24} purchases in reference order with their bundled art

  @MC-store_orders-02
  Scenario: Scrolling loads the next page once
    When I open the purchases list
    And I scroll the purchases list until the next page loads
    Then the backend received {1} requests for {'GET /v1/purchases?offset=24&limit=24'}
    And the purchases list shows {48} purchases

  @MC-store_orders-03
  Scenario: The preview hands over to the app exactly once
    When I open the purchases list
    And I tap {'Birthday bundle'}
    Then I see the purchase preview for {'Birthday bundle'}
    When I tap {'Open details'}
    Then the app was asked to open purchase {'Birthday bundle'}

  @MC-store_orders-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the purchases list
    And I scroll the purchases list until I see {'Midnight haul'}
    And I tap {'Midnight haul'}
    When I swipe back
    Then I don't see the purchase preview
    And the purchases list keeps its scroll position

  @MC-store_orders-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/purchases'} with {'server_error'}
    When I open the purchases list
    Then I see {'Purchases could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Birthday bundle'}

  @MC-store_orders-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the purchases list
    And I tap {'Birthday bundle'}
    Then I see {'Details öffnen'}

  @MC-store_orders-08
  Scenario Outline: Tapping a purchase previews that purchase
    When I open the purchases list
    And I tap {<tap>}
    Then I see the purchase preview for {<expect>}

    Examples:
      | tap              | expect           |
      | 'Birthday haul'  | 'Birthday haul'  |
      | 'Birthday picks' | 'Birthday picks' |
