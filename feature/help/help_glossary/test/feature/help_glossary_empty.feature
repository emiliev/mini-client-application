# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No terms

  @MC-help_glossary-07
  Scenario: An empty list says so
    Given the backend serves {'editorial.terms_empty'}
    When I open the terms list
    Then I see {'No terms yet'}
