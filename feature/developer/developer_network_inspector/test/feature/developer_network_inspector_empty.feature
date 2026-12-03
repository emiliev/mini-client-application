# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No requests

  @MC-developer_network_inspector-07
  Scenario: An empty list says so
    Given the backend serves {'platform.requests_empty'}
    When I open the requests list
    Then I see {'No requests yet'}
