# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Privacy
  Analytics consent, data export/delete requests. The index lists its rows; a
  tap on one hands over to the app.

  @MC-settings_privacy-01 @smoke
  Scenario: The index shows its title and its rows
    When I open the privacy
    Then I see {'Privacy'}
    And I see {'Analytics consent'}
    And I see {'Export my data'}
    And I see {'Delete my account'}

  @MC-settings_privacy-02
  Scenario: A tap on a row asks the app to open it once
    When I open the privacy
    And I tap {'Export my data'}
    Then the export page was opened {1} time
    And the consent page was opened {0} time
    And the deletion page was opened {0} time

  @MC-settings_privacy-03
  Scenario: In German the rows come from the German strings
    Given the device locale is {'de'}
    When I open the privacy
    Then I see {'Datenschutz'}
    And I see {'Einwilligung zur Analyse'}
