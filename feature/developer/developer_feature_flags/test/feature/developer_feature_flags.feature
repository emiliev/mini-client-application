# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Feature flags
  Inspect and override feature flags. The index lists its rows; a tap on one
  hands over to the app.

  @MC-developer_feature_flags-01 @smoke
  Scenario: The index shows its title and its rows
    When I open the feature flags
    Then I see {'Feature flags'}
    And I see {'Remote flags'}
    And I see {'Local overrides'}

  @MC-developer_feature_flags-02
  Scenario: A tap on a row asks the app to open it once
    When I open the feature flags
    And I tap {'Local overrides'}
    Then the overrides page was opened {1} time
    And the remote page was opened {0} time

  @MC-developer_feature_flags-03
  Scenario: In German the rows come from the German strings
    Given the device locale is {'de'}
    When I open the feature flags
    Then I see {'Feature-Flags'}
    And I see {'Entfernte Flags'}
