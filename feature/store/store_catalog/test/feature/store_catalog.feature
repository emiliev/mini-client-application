# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse products
  Product catalogue with filters. Fans page through the products, preview one
  and open it.

  Background:
    Given the backend serves {'commerce.products'}

  @MC-store_catalog-01 @smoke
  Scenario: The first page lists 20 products in name order
    When I open the products list
    Then I see {'Catalogue'}
    And the backend received {'GET /v1/products?offset=0&limit=20'}
    And I see the first {20} products in name order with their bundled art

  @MC-store_catalog-02
  Scenario: Scrolling loads the next page once
    When I open the products list
    And I scroll the products list until the next page loads
    Then the backend received {1} requests for {'GET /v1/products?offset=20&limit=20'}
    And the products list shows {40} products

  @MC-store_catalog-03
  Scenario: The preview hands over to the app exactly once
    When I open the products list
    And I tap {'Anniversary Edition'}
    Then I see the product preview for {'Anniversary Edition'}
    When I tap {'Open details'}
    Then the app was asked to open product {'Anniversary Edition'}

  @MC-store_catalog-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the products list
    And I scroll the products list until I see {'Omnibus Art Print'}
    And I tap {'Omnibus Art Print'}
    When I swipe back
    Then I don't see the product preview
    And the products list keeps its scroll position

  @MC-store_catalog-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/products'} with {'server_error'}
    When I open the products list
    Then I see {'Products could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Anniversary Art Print'}

  @MC-store_catalog-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the products list
    And I tap {'Anniversary Edition'}
    Then I see {'Details öffnen'}

  @MC-store_catalog-08
  Scenario Outline: Tapping a product previews that product
    When I open the products list
    And I tap {<tap>}
    Then I see the product preview for {<expect>}

    Examples:
      | tap                   | expect                |
      | 'Anniversary Bundle'  | 'Anniversary Bundle'  |
      | 'Anniversary Box Set' | 'Anniversary Box Set' |
