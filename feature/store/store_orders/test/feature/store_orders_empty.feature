# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No purchases

  @MC-store_orders-07
  Scenario: An empty list says so
    Given the backend serves {'commerce.purchases_empty'}
    When I open the purchases list
    Then I see {'No purchases yet'}
