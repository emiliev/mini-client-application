# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Create a purchase in 3 steps
  Address, shipping, mock payment, review, confirm; completes with order id. A
  purchase is created field by field and a review. The wizard keeps every
  value, sends one request and ends with the new purchase's id.

  Background:
    Given the backend serves {'identity.default'}
    And the backend serves {'commerce.purchases'}
    And I am signed in as {'reader@mini-client.test'}

  @MC-store_checkout-01 @smoke
  Scenario: The first step opens with an empty order reference
    When I open the purchase flow
    Then I am on step {1}
    And I see {'Checkout'}
    And the field {'Order reference'} shows {''}

  @MC-store_checkout-02
  Scenario: An empty order reference blocks the first step
    When I open the purchase flow
    And I tap {'Next'}
    Then the error {'Enter a order reference.'} shows under the field {'Order reference'}
    And I am on step {1}

  @MC-store_checkout-03
  Scenario: Back keeps what was entered
    When I open the purchase flow
    And I enter {'Gift for Ada'} in the field {'Order reference'}
    And I tap {'Next'}
    Then I am on step {2}
    When I tap {'Back'}
    Then I am on step {1}
    And the field {'Order reference'} shows {'Gift for Ada'}

  @MC-store_checkout-04
  Scenario: Finishing sends one request and ends with the new id
    When I open the purchase flow
    And I enter {'Gift for Ada'} in the field {'Order reference'}
    And I tap {'Next'}
    And I enter {'Please wrap the omnibus.'} in the field {'Note for the store'}
    And I tap {'Next'}
    Then I am on step {3}
    And I see {'Order reference: Gift for Ada'}
    When I tap {'Send purchase'}
    Then the backend received {1} requests for {'POST /v1/me/purchases'}
    And the flow completed with {'od-1'}

  @MC-store_checkout-05
  Scenario: A double tap on the last step sends one request
    When I open the purchase flow
    And I enter {'Gift for Ada'} in the field {'Order reference'}
    And I tap {'Next'}
    And I enter {'Please wrap the omnibus.'} in the field {'Note for the store'}
    And I tap {'Next'}
    And I tap {'Send purchase'} twice in quick succession
    Then the backend received {1} requests for {'POST /v1/me/purchases'}
    And the flow completed with {'od-1'}

  @MC-store_checkout-06
  Scenario: A order reference the backend refuses takes the wizard back to the first step
    When I open the purchase flow
    And I enter {'Weekend restock'} in the field {'Order reference'}
    And I tap {'Next'}
    And I enter {'Please wrap the omnibus.'} in the field {'Note for the store'}
    And I tap {'Next'}
    When I tap {'Send purchase'}
    Then the backend answered {'POST /v1/me/purchases'} with {400}
    And I am on step {1}
    And the error {'This order reference was not accepted.'} shows under the field {'Order reference'}
    And the flow has not completed

  @MC-store_checkout-07
  Scenario: A too long order reference is refused before a request is spent on it
    When I open the purchase flow
    And I enter {'ddddddddddddddddddddddddddddddddddddddddddddddddd'} in the field {'Order reference'}
    Then the error {'Use at most 40 characters.'} shows under the field {'Order reference'}

  @MC-store_checkout-08
  Scenario: A session that ends while the save runs hands out no result
    When I open the purchase flow
    And I enter {'Gift for Ada'} in the field {'Order reference'}
    And I tap {'Next'}
    And I enter {'Please wrap the omnibus.'} in the field {'Note for the store'}
    And I tap {'Next'}
    Given the backend holds {'POST /v1/me/purchases'}
    And I tap {'Send purchase'}
    And the app sends {'POST /v1/me/purchases'}
    And the session ends elsewhere
    And the backend releases {'POST /v1/me/purchases'}
    Then I see {'You are no longer signed in as before'}
    And the flow has not completed
