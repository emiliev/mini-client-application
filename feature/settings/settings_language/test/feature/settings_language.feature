# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Language
  Locale switch (exercises every feature's ARB set). The index lists its rows;
  a tap on one hands over to the app.

  @MC-settings_language-01 @smoke
  Scenario: The index shows its title and its rows
    When I open the language
    Then I see {'Language'}
    And I see {'English'}
    And I see {'German'}

  @MC-settings_language-02
  Scenario: A tap on a row asks the app to open it once
    When I open the language
    And I tap {'German'}
    Then the german page was opened {1} time
    And the english page was opened {0} time

  @MC-settings_language-03
  Scenario: In German the rows come from the German strings
    Given the device locale is {'de'}
    When I open the language
    Then I see {'Sprache'}
    And I see {'Englisch'}
