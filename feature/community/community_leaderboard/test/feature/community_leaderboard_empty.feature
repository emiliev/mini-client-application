# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No leaders

  @MC-community_leaderboard-07
  Scenario: An empty list says so
    Given the backend serves {'community.leaders_empty'}
    When I open the leaders list
    Then I see {'No leaders yet'}
