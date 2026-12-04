# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No reviews

  @MC-community_reviews-07
  Scenario: An empty list says so
    Given the backend serves {'community.reviews_empty'}
    When I open the reviews list
    Then I see {'No reviews yet'}
