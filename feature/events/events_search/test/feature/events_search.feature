# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Search events by name
  Event search. Fans type the start of a name and see the events that match,
  in name order, page by page, and open one.

  Background:
    Given the backend serves {'events.events'}

  @MC-events_search-01 @smoke
  Scenario: Typing a prefix shows the matching events in name order
    When I open the search
    And I type {'as'}
    Then the backend received {1} requests for {'GET /v1/events'}
    And the backend received {'GET /v1/events?nameStartsWith=as&orderBy=name&offset=0&limit=24'}
    And I see {'Ashen Accord'}
    And the sort {'Name A–Z'} is chosen

  @MC-events_search-02
  Scenario: A prefix nothing matches shows the empty state
    When I open the search
    And I type {'zzzz'}
    Then I see {'No events found'}
    And I see {'No event’s name starts with “zzzz”. Check the spelling.'}

  @MC-events_search-03
  Scenario: A failed search explains the problem and retries
    Given the backend fails {'GET /v1/events'} with {'server_error'}
    When I open the search
    And I type {'as'}
    Then I see {'The search failed'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Ashen Accord'}

  @MC-events_search-04
  Scenario: Scrolling to the end of the first page loads the second once
    When I open the search
    And I type {'as'}
    And I scroll the results until the next page loads
    Then the backend received {1} requests for {'GET /v1/events?nameStartsWith=as&orderBy=name&offset=24&limit=24'}

  @MC-events_search-05
  Scenario: A sort chip searches the same query again from the first page
    When I open the search
    And I type {'as'}
    And I tap the sort chip {'Name Z–A'}
    Then the backend received {1} requests for {'GET /v1/events?nameStartsWith=as&orderBy=-name&offset=0&limit=24'}
    And the sort {'Name Z–A'} is chosen

  @MC-events_search-06
  Scenario: The recent searches keep what was found, and the facets wait for a query
    When I open the search
    And I search for each of {'as'}
    And the app finishes writing to storage
    And I open the search again
    Then the recent searches are {'as'}
    And the facets are not shown

  @MC-events_search-07
  Scenario: A double tap on a result hands it over once
    When I open the search
    And I type {'as'}
    And I tap the result {'Ashen Convergence'} twice in quick succession
    Then the app was asked to open event {'Ashen Convergence'}

  @MC-events_search-08
  Scenario: A one-letter query sends nothing and shows the recent searches
    When I open the search
    And I type {'a'}
    Then the backend received {0} requests for {'GET /v1/events'}
    And the facets are not shown
