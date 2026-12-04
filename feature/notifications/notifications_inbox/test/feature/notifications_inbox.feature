# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse alerts
  In-app notifications inbox. Fans page through the alerts, preview one and
  open it.

  Background:
    Given the backend serves {'identity.alerts'}

  @MC-notifications_inbox-01 @smoke
  Scenario: The first page lists 24 alerts in headline order
    When I open the alerts list
    Then I see {'Inbox'}
    And the backend received {'GET /v1/alerts?offset=0&limit=24'}
    And I see the first {24} alerts in headline order with their bundled art

  @MC-notifications_inbox-02
  Scenario: Scrolling loads the next page once
    When I open the alerts list
    And I scroll the alerts list until the next page loads
    Then the backend received {1} requests for {'GET /v1/alerts?offset=24&limit=24'}
    And the alerts list shows {48} alerts

  @MC-notifications_inbox-03
  Scenario: The preview hands over to the app exactly once
    When I open the alerts list
    And I tap {'Club news in your shelf'}
    Then I see the alert preview for {'Club news in your shelf'}
    When I tap {'Open details'}
    Then the app was asked to open alert {'Club news in your shelf'}

  @MC-notifications_inbox-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the alerts list
    And I scroll the alerts list until I see {'Price drop on your list'}
    And I tap {'Price drop on your list'}
    When I swipe back
    Then I don't see the alert preview
    And the alerts list keeps its scroll position

  @MC-notifications_inbox-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/alerts'} with {'server_error'}
    When I open the alerts list
    Then I see {'Alerts could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Club news for you'}

  @MC-notifications_inbox-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the alerts list
    And I tap {'Club news in your shelf'}
    Then I see {'Details öffnen'}

  @MC-notifications_inbox-08
  Scenario Outline: Tapping a alert previews that alert
    When I open the alerts list
    And I tap {<tap>}
    Then I see the alert preview for {<expect>}

    Examples:
      | tap                       | expect                    |
      | 'Club news in your shelf' | 'Club news in your shelf' |
      | 'Club news for you'       | 'Club news for you'       |
