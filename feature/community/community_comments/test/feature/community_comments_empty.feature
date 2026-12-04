# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: No comments

  @MC-community_comments-07
  Scenario: An empty list says so
    Given the backend serves {'community.comments_empty'}
    When I open the comments list
    Then I see {'No comments yet'}
