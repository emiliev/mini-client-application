# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Create a ticket in 3 steps
  Support ticket form. A ticket is created field by field and a review. The
  wizard keeps every value, sends one request and ends with the new ticket's
  id.

  Background:
    Given the backend serves {'identity.default'}
    And the backend serves {'editorial.tickets'}
    And I am signed in as {'collector@mini-client.test'}

  @MC-help_contact-01 @smoke
  Scenario: The first step opens with an empty subject
    When I open the ticket flow
    Then I am on step {1}
    And I see {'Contact support'}
    And the field {'Subject'} shows {''}

  @MC-help_contact-02
  Scenario: An empty subject blocks the first step
    When I open the ticket flow
    And I tap {'Next'}
    Then the error {'Enter a subject.'} shows under the field {'Subject'}
    And I am on step {1}

  @MC-help_contact-03
  Scenario: Back keeps what was entered
    When I open the ticket flow
    And I enter {'My downloads stopped'} in the field {'Subject'}
    And I tap {'Next'}
    Then I am on step {2}
    When I tap {'Back'}
    Then I am on step {1}
    And the field {'Subject'} shows {'My downloads stopped'}

  @MC-help_contact-04
  Scenario: Finishing sends one request and ends with the new id
    When I open the ticket flow
    And I enter {'My downloads stopped'} in the field {'Subject'}
    And I tap {'Next'}
    And I enter {'The reader stops after page three.'} in the field {'Message'}
    And I tap {'Next'}
    Then I am on step {3}
    And I see {'Subject: My downloads stopped'}
    When I tap {'Send ticket'}
    Then the backend received {1} requests for {'POST /v1/me/tickets'}
    And the flow completed with {'tk-1'}

  @MC-help_contact-05
  Scenario: A double tap on the last step sends one request
    When I open the ticket flow
    And I enter {'My downloads stopped'} in the field {'Subject'}
    And I tap {'Next'}
    And I enter {'The reader stops after page three.'} in the field {'Message'}
    And I tap {'Next'}
    And I tap {'Send ticket'} twice in quick succession
    Then the backend received {1} requests for {'POST /v1/me/tickets'}
    And the flow completed with {'tk-1'}

  @MC-help_contact-06
  Scenario: A subject the backend refuses takes the wizard back to the first step
    When I open the ticket flow
    And I enter {'Library question'} in the field {'Subject'}
    And I tap {'Next'}
    And I enter {'The reader stops after page three.'} in the field {'Message'}
    And I tap {'Next'}
    When I tap {'Send ticket'}
    Then the backend answered {'POST /v1/me/tickets'} with {400}
    And I am on step {1}
    And the error {'This subject was not accepted.'} shows under the field {'Subject'}
    And the flow has not completed

  @MC-help_contact-07
  Scenario: A too long subject is refused before a request is spent on it
    When I open the ticket flow
    And I enter {'ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'} in the field {'Subject'}
    Then the error {'Use at most 60 characters.'} shows under the field {'Subject'}

  @MC-help_contact-08
  Scenario: A session that ends while the save runs hands out no result
    When I open the ticket flow
    And I enter {'My downloads stopped'} in the field {'Subject'}
    And I tap {'Next'}
    And I enter {'The reader stops after page three.'} in the field {'Message'}
    And I tap {'Next'}
    Given the backend holds {'POST /v1/me/tickets'}
    And I tap {'Send ticket'}
    And the app sends {'POST /v1/me/tickets'}
    And the session ends elsewhere
    And the backend releases {'POST /v1/me/tickets'}
    Then I see {'You are no longer signed in as before'}
    And the flow has not completed
