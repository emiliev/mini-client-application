# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No articles

  @MC-news_feed-07
  Scenario: An empty list says so
    Given the backend serves {'editorial.articles_empty'}
    When I open the articles list
    Then I see {'No articles yet'}
