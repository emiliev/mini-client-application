# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse articles
  Editorial news feed. Fans page through the articles, preview one and open
  it.

  Background:
    Given the backend serves {'editorial.articles'}

  @MC-news_feed-01 @smoke
  Scenario: The first page lists 20 articles in headline order
    When I open the articles list
    Then I see {'News'}
    And the backend received {'GET /v1/articles?offset=0&limit=20'}
    And I see the first {20} articles in headline order with their bundled art

  @MC-news_feed-02
  Scenario: Scrolling loads the next page once
    When I open the articles list
    And I scroll the articles list until the next page loads
    Then the backend received {1} requests for {'GET /v1/articles?offset=20&limit=20'}
    And the articles list shows {40} articles

  @MC-news_feed-03
  Scenario: The preview hands over to the app exactly once
    When I open the articles list
    And I tap {'Behind the Brass Wardens'}
    Then I see the article preview for {'Behind the Brass Wardens'}
    When I tap {'Open details'}
    Then the app was asked to open article {'Behind the Brass Wardens'}

  @MC-news_feed-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the articles list
    And I scroll the articles list until I see {'Notes on the Gilded Spire'}
    And I tap {'Notes on the Gilded Spire'}
    When I swipe back
    Then I don't see the article preview
    And the articles list keeps its scroll position

  @MC-news_feed-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/articles'} with {'server_error'}
    When I open the articles list
    Then I see {'Articles could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Behind the Ashen Accord'}

  @MC-news_feed-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the articles list
    And I tap {'Behind the Brass Wardens'}
    Then I see {'Details öffnen'}

  @MC-news_feed-08
  Scenario Outline: Tapping a article previews that article
    When I open the articles list
    And I tap {<tap>}
    Then I see the article preview for {<expect>}

    Examples:
      | tap                         | expect                      |
      | 'Behind the Cobalt Quarter' | 'Behind the Cobalt Quarter' |
      | 'Behind the Frost Signal'   | 'Behind the Frost Signal'   |
