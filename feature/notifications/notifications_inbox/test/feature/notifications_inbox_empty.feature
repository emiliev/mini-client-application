# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No alerts

  @MC-notifications_inbox-07
  Scenario: An empty list says so
    Given the backend serves {'identity.alerts_empty'}
    When I open the alerts list
    Then I see {'No alerts yet'}
