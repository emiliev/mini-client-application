# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: A run's page
  Series overview and status. Fans open one run, see it and favourite it.

  Background:
    Given the backend serves {'comics.runs'}
    And the backend serves {'identity.default'}

  @MC-series_details-01 @smoke
  Scenario: The page loads the run
    When I open run {420037}
    Then the backend received {'GET /v1/runs/420037'}
    And I see {'Northwind Annals'}
    And I see {'Add to favourites'}

  @MC-series_details-02
  Scenario: An unknown run says so
    When I open run {429545}
    Then I see {'Run not found'}

  @MC-series_details-03
  Scenario: A failed load offers Retry
    Given the backend fails {'GET /v1/runs/420037'} with {'server_error'}
    When I open run {420037}
    Then I see {'The run could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Northwind Annals'}

  @MC-series_details-04
  Scenario: A signed-in reader favourites the run
    Given I am signed in as {'collector@mini-client.test'}
    When I open run {420037}
    And I tap {'Add to favourites'}
    Then I see {'Remove from favourites'}
    And the favourite toggle shows {'Remove from favourites'} enabled and on
    And run {420037} is a favourite of {'collector@mini-client.test'}
    And the app announced {1} change to {'favourites'}

  @MC-series_details-05
  Scenario: Backing out of sign-in changes nothing and sends nothing
    When I open run {420037}
    And I tap {'Add to favourites'}
    And signing in is cancelled
    Then I see {'Add to favourites'}
    And the app was asked to sign in {1} time
    And the backend received {0} requests for {'* /v1/me/favourites/:kind/:id'}

  @MC-series_details-06
  Scenario: In German the toggle comes from the German strings
    Given the device locale is {'de'}
    When I open run {420037}
    Then I see {'Zu Favoriten hinzufügen'}

  @MC-series_details-07
  Scenario: Two pages of the same run agree on the favourite
    Given I am signed in as {'collector@mini-client.test'}
    When I open run {420037} on two pages
    And I tap {'Add to favourites'} on page {1}
    Then page {2} shows {'Remove from favourites'}
