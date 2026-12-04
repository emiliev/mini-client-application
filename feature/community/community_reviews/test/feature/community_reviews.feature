# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse reviews
  Reviews for an entity with sort and helpful votes. Fans page through the
  reviews, preview one and open it.

  Background:
    Given the backend serves {'community.reviews'}

  @MC-community_reviews-01 @smoke
  Scenario: The first page lists 20 reviews in headline order
    When I open the reviews list
    Then I see {'Reviews'}
    And the backend received {'GET /v1/reviews?offset=0&limit=20'}
    And I see the first {20} reviews in headline order with their bundled art

  @MC-community_reviews-02
  Scenario: Scrolling loads the next page once
    When I open the reviews list
    And I scroll the reviews list until the next page loads
    Then the backend received {1} requests for {'GET /v1/reviews?offset=20&limit=20'}
    And the reviews list shows {40} reviews

  @MC-community_reviews-03
  Scenario: The preview hands over to the app exactly once
    When I open the reviews list
    And I tap {'A bold debut'}
    Then I see the review preview for {'A bold debut'}
    When I tap {'Open details'}
    Then the app was asked to open review {'A bold debut'}

  @MC-community_reviews-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the reviews list
    And I scroll the reviews list until I see {'A quiet run'}
    And I tap {'A quiet run'}
    When I swipe back
    Then I don't see the review preview
    And the reviews list keeps its scroll position

  @MC-community_reviews-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/reviews'} with {'server_error'}
    When I open the reviews list
    Then I see {'Reviews could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'A bold debut'}

  @MC-community_reviews-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the reviews list
    And I tap {'A bold debut'}
    Then I see {'Details öffnen'}

  @MC-community_reviews-08
  Scenario Outline: Tapping a review previews that review
    When I open the reviews list
    And I tap {<tap>}
    Then I see the review preview for {<expect>}

    Examples:
      | tap                  | expect               |
      | 'A bold page turner' | 'A bold page turner' |
      | 'A bold first issue' | 'A bold first issue' |
