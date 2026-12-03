# Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

Feature: Browse downloads
  Downloaded comics; storage usage and cleanup. Fans page through the
  downloads, preview one and open it.

  Background:
    Given the backend serves {'library.downloads'}

  @MC-offline_downloads-01 @smoke
  Scenario: The first page lists 24 downloads in title order
    When I open the downloads list
    Then I see {'Downloads'}
    And the backend received {'GET /v1/downloads?offset=0&limit=24'}
    And I see the first {24} downloads in title order with their bundled art

  @MC-offline_downloads-02
  Scenario: Scrolling loads the next page once
    When I open the downloads list
    And I scroll the downloads list until the next page loads
    Then the backend received {1} requests for {'GET /v1/downloads?offset=24&limit=24'}
    And the downloads list shows {48} downloads

  @MC-offline_downloads-03
  Scenario: The preview hands over to the app exactly once
    When I open the downloads list
    And I tap {'Lanternfall #1'}
    Then I see the download preview for {'Lanternfall #1'}
    When I tap {'Open details'}
    Then the app was asked to open download {'Lanternfall #1'}

  @MC-offline_downloads-04
  Scenario: Going back from the preview keeps the list where I left it
    When I open the downloads list
    And I scroll the downloads list until I see {'Ravenhollow #4'}
    And I tap {'Ravenhollow #4'}
    When I swipe back
    Then I don't see the download preview
    And the downloads list keeps its scroll position

  @MC-offline_downloads-05
  Scenario: A failed first page offers Retry
    Given the backend fails {'GET /v1/downloads'} with {'server_error'}
    When I open the downloads list
    Then I see {'Downloads could not be loaded'}
    When the backend recovers
    And I tap {'Retry'}
    Then I see {'Lanternfall #1'}

  @MC-offline_downloads-06
  Scenario: In German the preview button comes from the German strings
    Given the device locale is {'de'}
    When I open the downloads list
    And I tap {'Lanternfall #1'}
    Then I see {'Details öffnen'}

  @MC-offline_downloads-08
  Scenario Outline: Tapping a download previews that download
    When I open the downloads list
    And I tap {<tap>}
    Then I see the download preview for {<expect>}

    Examples:
      | tap              | expect           |
      | 'Lanternfall #4' | 'Lanternfall #4' |
      | 'Lanternfall #3' | 'Lanternfall #3' |
