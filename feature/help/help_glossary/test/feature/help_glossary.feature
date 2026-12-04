# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse terms
  Marvel glossary A to Z. Fans page through the terms, preview one and open
  it.

  Background:
    Given the backend serves {'editorial.terms'}

  @MC-help_glossary-01 @smoke
  Scenario: The first page lists 24 terms in term order
    When I open the terms list
    Then I see {'Glossary'}
    And the backend received {'GET /v1/terms?offset=0&limit=24'}
    And I see the first {24} terms in term order with their bundled art

  @MC-help_glossary-02
  Scenario: Scrolling loads the next page once
    When I open the terms list
    And I scroll the terms list until the next page loads
    Then the backend received {1} requests for {'GET /v1/terms?offset=24&limit=24'}
    And the terms list shows {48} terms

  @MC-help_glossary-03
  Scenario: The preview hands over to the app exactly once
    When I open the terms list
    And I tap {'Annual cover'}
    Then I see the term preview for {'Annual cover'}
    When I tap {'Open details'}
    Then the app was asked to open term {'Annual cover'}

  @MC-help_glossary-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the terms list
    And I scroll the terms list until I see {'Legacy edition'}
    And I tap {'Legacy edition'}
    When I swipe back
    Then I don't see the term preview
    And the terms list keeps its scroll position

  @MC-help_glossary-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/terms'} with {'server_error'}
    When I open the terms list
    Then I see {'Terms could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Annual arc'}

  @MC-help_glossary-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the terms list
    And I tap {'Annual cover'}
    Then I see {'Details öffnen'}

  @MC-help_glossary-08
  Scenario Outline: Tapping a term previews that term
    When I open the terms list
    And I tap {<tap>}
    Then I see the term preview for {<expect>}

    Examples:
      | tap            | expect         |
      | 'Annual arc'   | 'Annual arc'   |
      | 'Annual cover' | 'Annual cover' |
