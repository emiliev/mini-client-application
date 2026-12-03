# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No events

  @MC-events_chronology-07
  Scenario: An empty list says so
    Given the backend serves {'events.events_empty'}
    When I open the events list
    Then I see {'No events yet'}
