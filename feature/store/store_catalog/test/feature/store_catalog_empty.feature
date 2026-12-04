# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No products

  @MC-store_catalog-07
  Scenario: An empty list says so
    Given the backend serves {'commerce.products_empty'}
    When I open the products list
    Then I see {'No products yet'}
