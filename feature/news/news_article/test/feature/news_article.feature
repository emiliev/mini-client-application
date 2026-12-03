# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: A article's page
  Article reader (markup rendering). Fans open one article, see it and
  favourite it.

  Background:
    Given the backend serves {'editorial.articles'}
    And the backend serves {'identity.default'}

  @MC-news_article-01 @smoke
  Scenario: The page loads the article
    When I open article {450054}
    Then the backend received {'GET /v1/articles/450054'}
    And I see {'Why we love the Gilded Spire'}
    And I see {'Add to favourites'}

  @MC-news_article-02
  Scenario: An unknown article says so
    When I open article {455038}
    Then I see {'Article not found'}

  @MC-news_article-03
  Scenario: A failed load offers Retry
    Given the backend fails {'GET /v1/articles/450054'} with {'server_error'}
    When I open article {450054}
    Then I see {'The article could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Why we love the Gilded Spire'}

  @MC-news_article-04
  Scenario: A signed-in reader favourites the article
    Given I am signed in as {'collector@mini-client.test'}
    When I open article {450054}
    And I tap {'Add to favourites'}
    Then I see {'Remove from favourites'}
    And the favourite toggle shows {'Remove from favourites'} enabled and on
    And article {450054} is a favourite of {'collector@mini-client.test'}
    And the app announced {1} change to {'favourites'}

  @MC-news_article-05
  Scenario: Backing out of sign-in changes nothing and sends nothing
    When I open article {450054}
    And I tap {'Add to favourites'}
    And signing in is cancelled
    Then I see {'Add to favourites'}
    And the app was asked to sign in {1} time
    And the backend received {0} requests for {'* /v1/me/favourites/:kind/:id'}

  @MC-news_article-06
  Scenario: In German the toggle comes from the German strings
    Given the device locale is {'de'}
    When I open article {450054}
    Then I see {'Zu Favoriten hinzufügen'}

  @MC-news_article-07
  Scenario: Two pages of the same article agree on the favourite
    Given I am signed in as {'collector@mini-client.test'}
    When I open article {450054} on two pages
    And I tap {'Add to favourites'} on page {1}
    Then page {2} shows {'Remove from favourites'}
