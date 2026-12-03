# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Search creators by name
  Creator search. Fans type the start of a name and see the creators that
  match, in name order, page by page, and open one.

  Background:
    Given the backend serves {'comics.creators'}

  @MC-creators_search-01 @smoke
  Scenario: Typing a prefix shows the matching creators in name order
    When I open the search
    And I type {'ad'}
    Then the backend received {1} requests for {'GET /v1/creators'}
    And the backend received {'GET /v1/creators?nameStartsWith=ad&orderBy=name&offset=0&limit=20'}
    And I see {'Ada Ashdown'}
    And the sort {'Name A–Z'} is chosen

  @MC-creators_search-02
  Scenario: A prefix nothing matches shows the empty state
    When I open the search
    And I type {'zzzz'}
    Then I see {'No creators found'}
    And I see {'No creator’s name starts with “zzzz”. Check the spelling.'}

  @MC-creators_search-03
  Scenario: A failed search explains the problem and retries
    Given the backend fails {'GET /v1/creators'} with {'server_error'}
    When I open the search
    And I type {'ad'}
    Then I see {'The search failed'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Ada Ashdown'}

  @MC-creators_search-04
  Scenario: Scrolling to the end of the first page loads the second once
    When I open the search
    And I type {'ad'}
    And I scroll the results until the next page loads
    Then the backend received {1} requests for {'GET /v1/creators?nameStartsWith=ad&orderBy=name&offset=20&limit=20'}

  @MC-creators_search-05
  Scenario: A sort chip searches the same query again from the first page
    When I open the search
    And I type {'ad'}
    And I tap the sort chip {'Name Z–A'}
    Then the backend received {1} requests for {'GET /v1/creators?nameStartsWith=ad&orderBy=-name&offset=0&limit=20'}
    And the sort {'Name Z–A'} is chosen

  @MC-creators_search-06
  Scenario: The recent searches keep what was found, and the facets wait for a query
    When I open the search
    And I search for each of {'ad'}
    And the app finishes writing to storage
    And I open the search again
    Then the recent searches are {'ad'}
    And the facets are not shown

  @MC-creators_search-07
  Scenario: A double tap on a result hands it over once
    When I open the search
    And I type {'ad'}
    And I tap the result {'Ada Ashdown'} twice in quick succession
    Then the app was asked to open creator {'Ada Ashdown'}

  @MC-creators_search-08
  Scenario: A one-letter query sends nothing and shows the recent searches
    When I open the search
    And I type {'a'}
    Then the backend received {0} requests for {'GET /v1/creators'}
    And the facets are not shown
