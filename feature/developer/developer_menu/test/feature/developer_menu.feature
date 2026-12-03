# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Developer menu
  Dev menu: backend latency/failure knobs via `NetworkDiagnostics`. The index
  lists its rows; a tap on one hands over to the app.

  @MC-developer_menu-01 @smoke
  Scenario: The index shows its title and its rows
    When I open the developer menu
    Then I see {'Developer menu'}
    And I see {'Backend latency'}
    And I see {'Injected failures'}
    And I see {'Scenarios'}

  @MC-developer_menu-02
  Scenario: A tap on a row asks the app to open it once
    When I open the developer menu
    And I tap {'Scenarios'}
    Then the scenarios page was opened {1} time
    And the latency page was opened {0} time
    And the failures page was opened {0} time

  @MC-developer_menu-03
  Scenario: In German the rows come from the German strings
    Given the device locale is {'de'}
    When I open the developer menu
    Then I see {'Entwicklermenü'}
    And I see {'Backend-Latenz'}
