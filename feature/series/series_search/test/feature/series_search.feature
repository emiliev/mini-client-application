# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Search runs by title
  Series search. Fans type the start of a title and see the runs that match,
  in title order, page by page, and open one.

  Background:
    Given the backend serves {'comics.runs'}

  @MC-series_search-01 @smoke
  Scenario: Typing a prefix shows the matching runs in title order
    When I open the search
    And I type {'la'}
    Then the backend received {1} requests for {'GET /v1/runs'}
    And the backend received {'GET /v1/runs?titleStartsWith=la&orderBy=title&offset=0&limit=20'}
    And I see {'Lanternfall Adventures'}
    And the sort {'Title A–Z'} is chosen

  @MC-series_search-02
  Scenario: A prefix nothing matches shows the empty state
    When I open the search
    And I type {'zzzz'}
    Then I see {'No runs found'}
    And I see {'No run’s title starts with “zzzz”. Check the spelling.'}

  @MC-series_search-03
  Scenario: A failed search explains the problem and retries
    Given the backend fails {'GET /v1/runs'} with {'server_error'}
    When I open the search
    And I type {'la'}
    Then I see {'The search failed'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Lanternfall Adventures'}

  @MC-series_search-04
  Scenario: Scrolling to the end of the first page loads the second once
    When I open the search
    And I type {'la'}
    And I scroll the results until the next page loads
    Then the backend received {1} requests for {'GET /v1/runs?titleStartsWith=la&orderBy=title&offset=20&limit=20'}

  @MC-series_search-05
  Scenario: A sort chip searches the same query again from the first page
    When I open the search
    And I type {'la'}
    And I tap the sort chip {'Title Z–A'}
    Then the backend received {1} requests for {'GET /v1/runs?titleStartsWith=la&orderBy=-title&offset=0&limit=20'}
    And the sort {'Title Z–A'} is chosen

  @MC-series_search-06
  Scenario: The recent searches keep what was found, and the facets wait for a query
    When I open the search
    And I search for each of {'la'}
    And the app finishes writing to storage
    And I open the search again
    Then the recent searches are {'la'}
    And the facets are not shown

  @MC-series_search-07
  Scenario: A double tap on a result hands it over once
    When I open the search
    And I type {'la'}
    And I tap the result {'Lanternfall Annals'} twice in quick succession
    Then the app was asked to open run {'Lanternfall Annals'}

  @MC-series_search-08
  Scenario: A one-letter query sends nothing and shows the recent searches
    When I open the search
    And I type {'l'}
    Then the backend received {0} requests for {'GET /v1/runs'}
    And the facets are not shown
