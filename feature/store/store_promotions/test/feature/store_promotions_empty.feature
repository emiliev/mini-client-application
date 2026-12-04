# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No promotions

  @MC-store_promotions-07
  Scenario: An empty list says so
    Given the backend serves {'commerce.promotions_empty'}
    When I open the promotions list
    Then I see {'No promotions yet'}
