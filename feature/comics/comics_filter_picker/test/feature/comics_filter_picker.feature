# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Create a filter in 3 steps
  Multi-step filter picker; completes with a filter result. A filter is
  created field by field and a review. The wizard keeps every value, sends one
  request and ends with the new filter's id.

  Background:
    Given the backend serves {'identity.default'}
    And the backend serves {'comics.comic_filters'}
    And I am signed in as {'reader@mini-client.test'}

  @MC-comics_filter_picker-01 @smoke
  Scenario: The first step opens with an empty filter name
    When I open the filter flow
    Then I am on step {1}
    And I see {'Filter comics'}
    And the field {'Filter name'} shows {''}

  @MC-comics_filter_picker-02
  Scenario: An empty filter name blocks the first step
    When I open the filter flow
    And I tap {'Next'}
    Then the error {'Enter a filter name.'} shows under the field {'Filter name'}
    And I am on step {1}

  @MC-comics_filter_picker-03
  Scenario: Back keeps what was entered
    When I open the filter flow
    And I enter {'Silver age team-ups'} in the field {'Filter name'}
    And I tap {'Next'}
    Then I am on step {2}
    When I tap {'Back'}
    Then I am on step {1}
    And the field {'Filter name'} shows {'Silver age team-ups'}

  @MC-comics_filter_picker-04
  Scenario: Finishing sends one request and ends with the new id
    When I open the filter flow
    And I enter {'Silver age team-ups'} in the field {'Filter name'}
    And I tap {'Next'}
    And I enter {'one-shots'} in the field {'Format'}
    And I tap {'Next'}
    Then I am on step {3}
    And I see {'Filter name: Silver age team-ups'}
    When I tap {'Send filter'}
    Then the backend received {1} requests for {'POST /v1/me/comic-filters'}
    And the flow completed with {'cf-1'}

  @MC-comics_filter_picker-05
  Scenario: A double tap on the last step sends one request
    When I open the filter flow
    And I enter {'Silver age team-ups'} in the field {'Filter name'}
    And I tap {'Next'}
    And I enter {'one-shots'} in the field {'Format'}
    And I tap {'Next'}
    And I tap {'Send filter'} twice in quick succession
    Then the backend received {1} requests for {'POST /v1/me/comic-filters'}
    And the flow completed with {'cf-1'}

  @MC-comics_filter_picker-06
  Scenario: A filter name the backend refuses takes the wizard back to the first step
    When I open the filter flow
    And I enter {'Modern age annuals'} in the field {'Filter name'}
    And I tap {'Next'}
    And I enter {'one-shots'} in the field {'Format'}
    And I tap {'Next'}
    When I tap {'Send filter'}
    Then the backend answered {'POST /v1/me/comic-filters'} with {400}
    And I am on step {1}
    And the error {'This filter name was not accepted.'} shows under the field {'Filter name'}
    And the flow has not completed

  @MC-comics_filter_picker-07
  Scenario: A too long filter name is refused before a request is spent on it
    When I open the filter flow
    And I enter {'ddddddddddddddddddddddddddddddddddddddddddddddddd'} in the field {'Filter name'}
    Then the error {'Use at most 40 characters.'} shows under the field {'Filter name'}

  @MC-comics_filter_picker-08
  Scenario: A session that ends while the save runs hands out no result
    When I open the filter flow
    And I enter {'Silver age team-ups'} in the field {'Filter name'}
    And I tap {'Next'}
    And I enter {'one-shots'} in the field {'Format'}
    And I tap {'Next'}
    Given the backend holds {'POST /v1/me/comic-filters'}
    And I tap {'Send filter'}
    And the app sends {'POST /v1/me/comic-filters'}
    And the session ends elsewhere
    And the backend releases {'POST /v1/me/comic-filters'}
    Then I see {'You are no longer signed in as before'}
    And the flow has not completed
