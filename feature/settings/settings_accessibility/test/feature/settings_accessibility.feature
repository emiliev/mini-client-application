# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Accessibility
  Text scale, reduce motion, high contrast. Each choice applies app-wide at
  once.

  Background:
    Given the backend serves {'identity.default'}

  @MC-settings_accessibility-01 @smoke
  Scenario: With the defaults, nothing is changed and nobody was asked to sign in
    When I open the accessibility
    Then I see {'Accessibility'}
    And the density is {'Comfortable'}
    And I see {'Reduce motion'}
    And the app was asked to sign in {0} time

  @MC-settings_accessibility-02
  Scenario: A choice applies app-wide and the page shows it
    When I open the accessibility
    And I choose the density {'Compact'}
    Then the density is {'Compact'}
    And the app uses the density {'compact'}

  @MC-settings_accessibility-03
  Scenario: In German the labels come from the German strings
    Given the device locale is {'de'}
    When I open the accessibility
    Then I see {'Barrierefreiheit'}
    And the density is {'Großzügig'}
