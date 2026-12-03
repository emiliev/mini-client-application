# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Search issues by title
  Comic title search with facets. Fans type the start of a title and see the
  issues that match, in title order, page by page, and open one.

  Background:
    Given the backend serves {'comics.issues'}

  @MC-comics_search-01 @smoke
  Scenario: Typing a prefix shows the matching issues in title order
    When I open the search
    And I type {'as'}
    Then the backend received {1} requests for {'GET /v1/issues'}
    And the backend received {'GET /v1/issues?titleStartsWith=as&orderBy=title&offset=0&limit=24'}
    And I see {'Ashgrove #1'}
    And the sort {'Title A–Z'} is chosen

  @MC-comics_search-02
  Scenario: A prefix nothing matches shows the empty state
    When I open the search
    And I type {'zzzz'}
    Then I see {'No issues found'}
    And I see {'No issue’s title starts with “zzzz”. Check the spelling.'}

  @MC-comics_search-03
  Scenario: A failed search explains the problem and retries
    Given the backend fails {'GET /v1/issues'} with {'server_error'}
    When I open the search
    And I type {'as'}
    Then I see {'The search failed'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Ashgrove #1'}

  @MC-comics_search-04
  Scenario: Scrolling to the end of the first page loads the second once
    When I open the search
    And I type {'as'}
    And I scroll the results until the next page loads
    Then the backend received {1} requests for {'GET /v1/issues?titleStartsWith=as&orderBy=title&offset=24&limit=24'}

  @MC-comics_search-05
  Scenario: A sort chip searches the same query again from the first page
    When I open the search
    And I type {'as'}
    And I tap the sort chip {'Title Z–A'}
    Then the backend received {1} requests for {'GET /v1/issues?titleStartsWith=as&orderBy=-title&offset=0&limit=24'}
    And the sort {'Title Z–A'} is chosen

  @MC-comics_search-06
  Scenario: The recent searches keep what was found, and the facets wait for a query
    When I open the search
    And I search for each of {'as'}
    And the app finishes writing to storage
    And I open the search again
    Then the recent searches are {'as'}
    And the facets are not shown

  @MC-comics_search-07
  Scenario: A double tap on a result hands it over once
    When I open the search
    And I type {'as'}
    And I tap the result {'Ashgrove #11'} twice in quick succession
    Then the app was asked to open issue {'Ashgrove #11'}

  @MC-comics_search-08
  Scenario: A one-letter query sends nothing and shows the recent searches
    When I open the search
    And I type {'a'}
    Then the backend received {0} requests for {'GET /v1/issues'}
    And the facets are not shown
