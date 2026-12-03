# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Notifications
  Notification categories and quiet hours. The index lists its rows; a tap on
  one hands over to the app.

  @MC-settings_notifications-01 @smoke
  Scenario: The index shows its title and its rows
    When I open the notifications
    Then I see {'Notifications'}
    And I see {'New issues'}
    And I see {'Event news'}
    And I see {'Quiet hours'}

  @MC-settings_notifications-02
  Scenario: A tap on a row asks the app to open it once
    When I open the notifications
    And I tap {'Quiet hours'}
    Then the quiet hours page was opened {1} time
    And the new issues page was opened {0} time
    And the events page was opened {0} time

  @MC-settings_notifications-03
  Scenario: In German the rows come from the German strings
    Given the device locale is {'de'}
    When I open the notifications
    Then I see {'Benachrichtigungen'}
    And I see {'Neue Ausgaben'}
