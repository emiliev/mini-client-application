# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: A product's page
  Product page, variants, add to cart. Fans open one product, see it and
  favourite it.

  Background:
    Given the backend serves {'commerce.products'}
    And the backend serves {'identity.default'}

  @MC-store_product_details-01 @smoke
  Scenario: The page loads the product
    When I open product {540018}
    Then the backend received {'GET /v1/products/540018'}
    And I see {'Deluxe Bundle'}
    And I see {'Add to favourites'}

  @MC-store_product_details-02
  Scenario: An unknown product says so
    When I open product {545655}
    Then I see {'Product not found'}

  @MC-store_product_details-03
  Scenario: A failed load offers Retry
    Given the backend fails {'GET /v1/products/540018'} with {'server_error'}
    When I open product {540018}
    Then I see {'The product could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Deluxe Bundle'}

  @MC-store_product_details-04
  Scenario: A signed-in reader favourites the product
    Given I am signed in as {'reader@mini-client.test'}
    When I open product {540018}
    And I tap {'Add to favourites'}
    Then I see {'Remove from favourites'}
    And the favourite toggle shows {'Remove from favourites'} enabled and on
    And product {540018} is a favourite of {'reader@mini-client.test'}
    And the app announced {1} change to {'favourites'}

  @MC-store_product_details-05
  Scenario: Backing out of sign-in changes nothing and sends nothing
    When I open product {540018}
    And I tap {'Add to favourites'}
    And signing in is cancelled
    Then I see {'Add to favourites'}
    And the app was asked to sign in {1} time
    And the backend received {0} requests for {'* /v1/me/favourites/:kind/:id'}

  @MC-store_product_details-06
  Scenario: In German the toggle comes from the German strings
    Given the device locale is {'de'}
    When I open product {540018}
    Then I see {'Zu Favoriten hinzufügen'}

  @MC-store_product_details-07
  Scenario: Two pages of the same product agree on the favourite
    Given I am signed in as {'reader@mini-client.test'}
    When I open product {540018} on two pages
    And I tap {'Add to favourites'} on page {1}
    Then page {2} shows {'Remove from favourites'}
