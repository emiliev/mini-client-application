# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Collection stats
  Collection value, completion and era charts. Each section loads, fails and
  retries on its own, and a tap hands its item over to the app.

  Background:
    Given the backend serves {'library.volumes'}
    And the backend serves {'library.shelves'}
    And the backend serves {'library.favourites'}

  @MC-library_collection_stats-01 @smoke
  Scenario: The sections show in order, each from its own request
    When I open the collection stats
    Then the sections are {'Owned volumes, Reading lists, Favourites'}
    And the {'owned'} section is ready
    And the {'shelves'} section is ready
    And the {'favourites'} section is ready
    And the backend received {1} requests for {'GET /v1/volumes'}
    And the backend received {1} requests for {'GET /v1/shelves'}
    And the backend received {1} requests for {'GET /v1/favourites'}

  @MC-library_collection_stats-02
  Scenario: A failing section shows its own error and Retry recovers only it
    Given the backend runs the scenario {'favourites.server_error'}
    When I open the collection stats
    Then only the {'favourites'} section shows an error
    And the section {'favourites'} was viewed {0} times
    When the backend recovers
    And I tap Retry in the {'favourites'} section
    Then the {'favourites'} section is ready
    And the section {'favourites'} was viewed {1} times

  @MC-library_collection_stats-03
  Scenario: A tap hands the favourite over to the app, once
    When I open the collection stats
    And I tap {'Amber Ballad'} in the {'favourites'} section twice in quick succession
    Then the app was asked to open favourite {460000} {1} times
    And the library collection stats tap was tracked with section {'favourites'}, kind {'favourite'} and id {'460000'}

  @MC-library_collection_stats-04
  Scenario: In German the headers come from the German strings
    Given the device locale is {'de'}
    When I open the collection stats
    Then the sections are {'Eigene Bände, Leselisten, Favoriten'}
