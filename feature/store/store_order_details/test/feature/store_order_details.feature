# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: A purchase's page
  Order status timeline and items. Fans open one purchase, see it and
  favourite it.

  Background:
    Given the backend serves {'commerce.purchases'}
    And the backend serves {'identity.default'}

  @MC-store_order_details-01 @smoke
  Scenario: The page loads the purchase
    When I open purchase {550008}
    Then the backend received {'GET /v1/purchases/550008'}
    And I see {'Club bundle'}
    And I see {'Add to favourites'}

  @MC-store_order_details-02
  Scenario: An unknown purchase says so
    When I open purchase {555646}
    Then I see {'Purchase not found'}

  @MC-store_order_details-03
  Scenario: A failed load offers Retry
    Given the backend fails {'GET /v1/purchases/550008'} with {'server_error'}
    When I open purchase {550008}
    Then I see {'The purchase could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Club bundle'}

  @MC-store_order_details-04
  Scenario: A signed-in reader favourites the purchase
    Given I am signed in as {'collector@mini-client.test'}
    When I open purchase {550008}
    And I tap {'Add to favourites'}
    Then I see {'Remove from favourites'}
    And the favourite toggle shows {'Remove from favourites'} enabled and on
    And purchase {550008} is a favourite of {'collector@mini-client.test'}
    And the app announced {1} change to {'favourites'}

  @MC-store_order_details-05
  Scenario: Backing out of sign-in changes nothing and sends nothing
    When I open purchase {550008}
    And I tap {'Add to favourites'}
    And signing in is cancelled
    Then I see {'Add to favourites'}
    And the app was asked to sign in {1} time
    And the backend received {0} requests for {'* /v1/me/favourites/:kind/:id'}

  @MC-store_order_details-06
  Scenario: In German the toggle comes from the German strings
    Given the device locale is {'de'}
    When I open purchase {550008}
    Then I see {'Zu Favoriten hinzufügen'}
