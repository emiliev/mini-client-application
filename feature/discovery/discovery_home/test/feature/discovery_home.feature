# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Discover
  Home dashboard: hero, continue reading, picks, news strip. Each section
  loads, fails and retries on its own, and a tap hands its item over to the
  app.

  Background:
    Given the backend serves {'events.events'}
    And the backend serves {'comics.issues'}
    And the backend serves {'editorial.articles'}

  @MC-discovery_home-01 @smoke
  Scenario: The sections show in order, each from its own request
    When I open the discover
    Then the sections are {'Crossover events, New issues, Latest news'}
    And the {'events'} section is ready
    And the {'issues'} section is ready
    And the {'news'} section is ready
    And the backend received {1} requests for {'GET /v1/events'}
    And the backend received {1} requests for {'GET /v1/issues'}
    And the backend received {1} requests for {'GET /v1/articles'}

  @MC-discovery_home-02
  Scenario: A failing section shows its own error and Retry recovers only it
    Given the backend runs the scenario {'events.server_error'}
    When I open the discover
    Then only the {'events'} section shows an error
    And the section {'events'} was viewed {0} times
    When the backend recovers
    And I tap Retry in the {'events'} section
    Then the {'events'} section is ready
    And the section {'events'} was viewed {1} times

  @MC-discovery_home-03
  Scenario: A tap hands the issue over to the app, once
    When I open the discover
    And I tap {'Ashgrove #1'} in the {'issues'} section twice in quick succession
    Then the app was asked to open issue {390000} {1} times
    And the discovery home tap was tracked with section {'issues'}, kind {'issue'} and id {'390000'}

  @MC-discovery_home-04
  Scenario: In German the headers come from the German strings
    Given the device locale is {'de'}
    When I open the discover
    Then the sections are {'Crossover-Ereignisse, Neue Ausgaben, Neueste Nachrichten'}
