# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Reading stats
  Personal reading analytics dashboard. Each section loads, fails and retries
  on its own, and a tap hands its item over to the app.

  Background:
    Given the backend serves {'library.visits'}
    And the backend serves {'library.downloads'}
    And the backend serves {'library.volumes'}

  @MC-insights_reading_stats-01 @smoke
  Scenario: The sections show in order, each from its own request
    When I open the reading stats
    Then the sections are {'Recently read, Downloads, My collection'}
    And the {'recent'} section is ready
    And the {'downloads'} section is ready
    And the {'collection'} section is ready
    And the backend received {1} requests for {'GET /v1/visits'}
    And the backend received {1} requests for {'GET /v1/downloads'}
    And the backend received {1} requests for {'GET /v1/volumes'}

  @MC-insights_reading_stats-02
  Scenario: A failing section shows its own error and Retry recovers only it
    Given the backend runs the scenario {'visits.server_error'}
    When I open the reading stats
    Then only the {'recent'} section shows an error
    And the section {'recent'} was viewed {0} times
    When the backend recovers
    And I tap Retry in the {'recent'} section
    Then the {'recent'} section is ready
    And the section {'recent'} was viewed {1} times

  @MC-insights_reading_stats-03
  Scenario: A tap hands the download over to the app, once
    When I open the reading stats
    And I tap {'Lanternfall #1'} in the {'downloads'} section twice in quick succession
    Then the app was asked to open download {500000} {1} times
    And the insights reading stats tap was tracked with section {'downloads'}, kind {'download'} and id {'500000'}

  @MC-insights_reading_stats-04
  Scenario: In German the headers come from the German strings
    Given the device locale is {'de'}
    When I open the reading stats
    Then the sections are {'Zuletzt gelesen, Downloads, Meine Sammlung'}
