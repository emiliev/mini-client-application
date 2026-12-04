# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Explore
  Browse by domain and category. Each section loads, fails and retries on its
  own, and a tap hands its item over to the app.

  Background:
    Given the backend serves {'characters.teams'}
    And the backend serves {'characters.locations'}
    And the backend serves {'comics.creators'}

  @MC-discovery_explore-01 @smoke
  Scenario: The sections show in order, each from its own request
    When I open the explore
    Then the sections are {'Teams, Locations, Creators'}
    And the {'teams'} section is ready
    And the {'locations'} section is ready
    And the {'creators'} section is ready
    And the backend received {1} requests for {'GET /v1/teams'}
    And the backend received {1} requests for {'GET /v1/locations'}
    And the backend received {1} requests for {'GET /v1/creators'}

  @MC-discovery_explore-02
  Scenario: A failing section shows its own error and Retry recovers only it
    Given the backend runs the scenario {'teams.server_error'}
    When I open the explore
    Then only the {'teams'} section shows an error
    And the section {'teams'} was viewed {0} times
    When the backend recovers
    And I tap Retry in the {'teams'} section
    Then the {'teams'} section is ready
    And the section {'teams'} was viewed {1} times

  @MC-discovery_explore-03
  Scenario: A tap hands the team over to the app, once
    When I open the explore
    And I tap {'Amber Brigade'} in the {'teams'} section twice in quick succession
    Then the app was asked to open team {300000} {1} times
    And the discovery explore tap was tracked with section {'teams'}, kind {'team'} and id {'300000'}

  @MC-discovery_explore-04
  Scenario: In German the headers come from the German strings
    Given the device locale is {'de'}
    When I open the explore
    Then the sections are {'Teams, Orte, Kreative'}
