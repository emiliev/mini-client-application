# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No achievements

  @MC-profile_achievements-07
  Scenario: An empty list says so
    Given the backend serves {'identity.achievements_empty'}
    When I open the achievements list
    Then I see {'No achievements yet'}
