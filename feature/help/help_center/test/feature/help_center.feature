# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Search topics by title
  FAQ search and articles. Fans type the start of a title and see the topics
  that match, in title order, page by page, and open one.

  Background:
    Given the backend serves {'editorial.topics'}

  @MC-help_center-01 @smoke
  Scenario: Typing a prefix shows the matching topics in title order
    When I open the search
    And I type {'re'}
    Then the backend received {1} requests for {'GET /v1/topics'}
    And the backend received {'GET /v1/topics?titleStartsWith=re&orderBy=title&offset=0&limit=20'}
    And I see {'Reader basics'}
    And the sort {'Title A–Z'} is chosen

  @MC-help_center-02
  Scenario: A prefix nothing matches shows the empty state
    When I open the search
    And I type {'zzzz'}
    Then I see {'No topics found'}
    And I see {'No topic’s title starts with “zzzz”. Check the spelling.'}

  @MC-help_center-03
  Scenario: A failed search explains the problem and retries
    Given the backend fails {'GET /v1/topics'} with {'server_error'}
    When I open the search
    And I type {'re'}
    Then I see {'The search failed'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Reader basics'}

  @MC-help_center-04
  Scenario: Scrolling to the end of the first page loads the second once
    When I open the search
    And I type {'re'}
    And I scroll the results until the next page loads
    Then the backend received {1} requests for {'GET /v1/topics?titleStartsWith=re&orderBy=title&offset=20&limit=20'}

  @MC-help_center-05
  Scenario: A sort chip searches the same query again from the first page
    When I open the search
    And I type {'re'}
    And I tap the sort chip {'Title Z–A'}
    Then the backend received {1} requests for {'GET /v1/topics?titleStartsWith=re&orderBy=-title&offset=0&limit=20'}
    And the sort {'Title Z–A'} is chosen

  @MC-help_center-06
  Scenario: The recent searches keep what was found, and the facets wait for a query
    When I open the search
    And I search for each of {'re'}
    And the app finishes writing to storage
    And I open the search again
    Then the recent searches are {'re'}
    And the facets are not shown

  @MC-help_center-07
  Scenario: A double tap on a result hands it over once
    When I open the search
    And I type {'re'}
    And I tap the result {'Reader limits'} twice in quick succession
    Then the app was asked to open topic {'Reader limits'}

  @MC-help_center-08
  Scenario: A one-letter query sends nothing and shows the recent searches
    When I open the search
    And I type {'r'}
    Then the backend received {0} requests for {'GET /v1/topics'}
    And the facets are not shown
