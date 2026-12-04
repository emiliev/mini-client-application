# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Create a review in 3 steps
  Write a review: rating, text, spoiler flag. A review is created field by
  field and a review. The wizard keeps every value, sends one request and ends
  with the new review's id.

  Background:
    Given the backend serves {'identity.default'}
    And the backend serves {'community.reviews'}
    And I am signed in as {'collector@mini-client.test'}

  @MC-community_review_compose-01 @smoke
  Scenario: The first step opens with an empty headline
    When I open the review flow
    Then I am on step {1}
    And I see {'Write a review'}
    And the field {'Headline'} shows {''}

  @MC-community_review_compose-02
  Scenario: An empty headline blocks the first step
    When I open the review flow
    And I tap {'Next'}
    Then the error {'Enter a headline.'} shows under the field {'Headline'}
    And I am on step {1}

  @MC-community_review_compose-03
  Scenario: Back keeps what was entered
    When I open the review flow
    And I enter {'A slow burn that pays off'} in the field {'Headline'}
    And I tap {'Next'}
    Then I am on step {2}
    When I tap {'Back'}
    Then I am on step {1}
    And the field {'Headline'} shows {'A slow burn that pays off'}

  @MC-community_review_compose-04
  Scenario: Finishing sends one request and ends with the new id
    When I open the review flow
    And I enter {'A slow burn that pays off'} in the field {'Headline'}
    And I tap {'Next'}
    And I enter {'The last page changes how the whole run reads.'} in the field {'Review'}
    And I tap {'Next'}
    Then I am on step {3}
    And I see {'Headline: A slow burn that pays off'}
    When I tap {'Send review'}
    Then the backend received {1} requests for {'POST /v1/me/reviews'}
    And the flow completed with {'rv-1'}

  @MC-community_review_compose-05
  Scenario: A double tap on the last step sends one request
    When I open the review flow
    And I enter {'A slow burn that pays off'} in the field {'Headline'}
    And I tap {'Next'}
    And I enter {'The last page changes how the whole run reads.'} in the field {'Review'}
    And I tap {'Next'}
    And I tap {'Send review'} twice in quick succession
    Then the backend received {1} requests for {'POST /v1/me/reviews'}
    And the flow completed with {'rv-1'}

  @MC-community_review_compose-06
  Scenario: A headline the backend refuses takes the wizard back to the first step
    When I open the review flow
    And I enter {'Such a clever return'} in the field {'Headline'}
    And I tap {'Next'}
    And I enter {'The last page changes how the whole run reads.'} in the field {'Review'}
    And I tap {'Next'}
    When I tap {'Send review'}
    Then the backend answered {'POST /v1/me/reviews'} with {400}
    And I am on step {1}
    And the error {'This headline was not accepted.'} shows under the field {'Headline'}
    And the flow has not completed

  @MC-community_review_compose-07
  Scenario: A too long headline is refused before a request is spent on it
    When I open the review flow
    And I enter {'ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'} in the field {'Headline'}
    Then the error {'Use at most 80 characters.'} shows under the field {'Headline'}

  @MC-community_review_compose-08
  Scenario: A session that ends while the save runs hands out no result
    When I open the review flow
    And I enter {'A slow burn that pays off'} in the field {'Headline'}
    And I tap {'Next'}
    And I enter {'The last page changes how the whole run reads.'} in the field {'Review'}
    And I tap {'Next'}
    Given the backend holds {'POST /v1/me/reviews'}
    And I tap {'Send review'}
    And the app sends {'POST /v1/me/reviews'}
    And the session ends elsewhere
    And the backend releases {'POST /v1/me/reviews'}
    Then I see {'You are no longer signed in as before'}
    And the flow has not completed
