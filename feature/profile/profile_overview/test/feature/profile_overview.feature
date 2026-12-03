# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: My profile
  Profile dashboard: stats, badges, recent activity. Each section loads, fails
  and retries on its own, and a tap hands its item over to the app.

  Background:
    Given the backend serves {'characters.teams'}
    And the backend serves {'characters.locations'}
    And the backend serves {'comics.creators'}

  @MC-profile_overview-01 @smoke
  Scenario: The sections show in order, each from its own request
    When I open the my profile
    Then the sections are {'Favourite teams, Places visited, Creators I follow'}
    And the {'teams'} section is ready
    And the {'places'} section is ready
    And the {'creators'} section is ready
    And the backend received {1} requests for {'GET /v1/teams'}
    And the backend received {1} requests for {'GET /v1/locations'}
    And the backend received {1} requests for {'GET /v1/creators'}

  @MC-profile_overview-02
  Scenario: A failing section shows its own error and Retry recovers only it
    Given the backend runs the scenario {'locations.server_error'}
    When I open the my profile
    Then only the {'places'} section shows an error
    And the section {'places'} was viewed {0} times
    When the backend recovers
    And I tap Retry in the {'places'} section
    Then the {'places'} section is ready
    And the section {'places'} was viewed {1} times

  @MC-profile_overview-03
  Scenario: A tap hands the creator over to the app, once
    When I open the my profile
    And I tap {'Ada Ashdown'} in the {'creators'} section twice in quick succession
    Then the app was asked to open creator {320000} {1} times
    And the profile overview tap was tracked with section {'creators'}, kind {'creator'} and id {'320000'}

  @MC-profile_overview-04
  Scenario: In German the headers come from the German strings
    Given the device locale is {'de'}
    When I open the my profile
    Then the sections are {'Lieblingsteams, Besuchte Orte, Gefolgte Kreative'}
