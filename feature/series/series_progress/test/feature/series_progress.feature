# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Reading progress
  Per-series reading progress dashboard. Each section loads, fails and retries
  on its own, and a tap hands its item over to the app.

  Background:
    Given the backend serves {'comics.issues'}
    And the backend serves {'comics.runs'}
    And the backend serves {'comics.creators'}

  @MC-series_progress-01 @smoke
  Scenario: The sections show in order, each from its own request
    When I open the reading progress
    Then the sections are {'Continue reading, Series I follow, Creators'}
    And the {'continue_reading'} section is ready
    And the {'following'} section is ready
    And the {'creators'} section is ready
    And the backend received {1} requests for {'GET /v1/issues'}
    And the backend received {1} requests for {'GET /v1/runs'}
    And the backend received {1} requests for {'GET /v1/creators'}

  @MC-series_progress-02
  Scenario: A failing section shows its own error and Retry recovers only it
    Given the backend runs the scenario {'runs.server_error'}
    When I open the reading progress
    Then only the {'following'} section shows an error
    And the section {'following'} was viewed {0} times
    When the backend recovers
    And I tap Retry in the {'following'} section
    Then the {'following'} section is ready
    And the section {'following'} was viewed {1} times

  @MC-series_progress-03
  Scenario: A tap hands the issue over to the app, once
    When I open the reading progress
    And I tap {'Ashgrove #1'} in the {'continue_reading'} section twice in quick succession
    Then the app was asked to open issue {390000} {1} times
    And the series progress tap was tracked with section {'continue_reading'}, kind {'issue'} and id {'390000'}

  @MC-series_progress-04
  Scenario: In German the headers come from the German strings
    Given the device locale is {'de'}
    When I open the reading progress
    Then the sections are {'Weiterlesen, Gefolgte Serien, Kreative'}
