// The split test libraries' public libraries and the names each exports
// (T-0094 OPT 3), for `SplitImports`. A table rather than a scan, so a
// render is the same wherever it runs (tests render exemplars in temporary
// copies that hold no utility/). test/split_imports_test.dart compares it
// with the libraries on disk: a new step or utility library fails there
// until it is listed.

/// Barrel URI -> (library URI -> exported names).
const splitLibraries = <String, Map<String, Set<String>>>{
  'package:mc_test_steps/mc_test_steps.dart': {
    'package:mc_test_steps/analytics/no_analytics_event_was_tracked.dart': {
      'noAnalyticsEventWasTracked',
    },
    'package:mc_test_steps/analytics/the_analytics_event_was_tracked.dart': {
      'theAnalyticsEventWasTracked',
    },
    'package:mc_test_steps/analytics/the_analytics_event_was_tracked_with.dart':
        {'theAnalyticsEventWasTrackedWith'},
    'package:mc_test_steps/analytics/the_screen_was_tracked.dart': {
      'theScreenWasTracked',
    },
    'package:mc_test_steps/analytics/the_screens_tracked_are.dart': {
      'theScreensTrackedAre',
    },
    'package:mc_test_steps/assertions/errors_were_reported.dart': {
      'errorsWereReported',
    },
    'package:mc_test_steps/assertions/i_dont_see.dart': {'iDontSee'},
    'package:mc_test_steps/assertions/i_see.dart': {'iSee'},
    'package:mc_test_steps/assertions/i_see_the_texts.dart': {'iSeeTheTexts'},
    'package:mc_test_steps/assertions/no_error_was_reported.dart': {
      'noErrorWasReported',
    },
    'package:mc_test_steps/assertions/nothing_overflows.dart': {
      'nothingOverflows',
    },
    'package:mc_test_steps/assertions/the_button_is_disabled.dart': {
      'theButtonIsDisabled',
    },
    'package:mc_test_steps/assertions/the_field_reads.dart': {'theFieldReads'},
    'package:mc_test_steps/assertions/the_session_belongs_to.dart': {
      'theSessionBelongsTo',
    },
    'package:mc_test_steps/assertions/the_toast_is_shown.dart': {
      'theToastIsShown',
    },
    'package:mc_test_steps/backend/the_app_sends.dart': {'theAppSends'},
    'package:mc_test_steps/backend/the_backend_answered_with.dart': {
      'theBackendAnsweredWith',
    },
    'package:mc_test_steps/backend/the_backend_fails_with.dart': {
      'theBackendFailsWith',
    },
    'package:mc_test_steps/backend/the_backend_fails_with_once.dart': {
      'theBackendFailsWithOnce',
    },
    'package:mc_test_steps/backend/the_backend_holds.dart': {'theBackendHolds'},
    'package:mc_test_steps/backend/the_backend_holds_the_next.dart': {
      'theBackendHoldsTheNext',
    },
    'package:mc_test_steps/backend/the_backend_received.dart': {
      'theBackendReceived',
    },
    'package:mc_test_steps/backend/the_backend_received_requests_for.dart': {
      'theBackendReceivedRequestsFor',
    },
    'package:mc_test_steps/backend/the_backend_received_with_a_token_of.dart': {
      'theBackendReceivedWithATokenOf',
    },
    'package:mc_test_steps/backend/the_backend_received_with_the_bearer_of.dart':
        {'theBackendReceivedWithTheBearerOf'},
    'package:mc_test_steps/backend/the_backend_received_with_the_body.dart': {
      'theBackendReceivedWithTheBody',
    },
    'package:mc_test_steps/backend/the_backend_recovers.dart': {
      'theBackendRecovers',
    },
    'package:mc_test_steps/backend/the_backend_releases.dart': {
      'theBackendReleases',
    },
    'package:mc_test_steps/backend/the_backend_runs_the_scenario.dart': {
      'theBackendRunsTheScenario',
    },
    'package:mc_test_steps/backend/the_backend_serves.dart': {
      'theBackendServes',
    },
    'package:mc_test_steps/data_table.dart': {'DataTable'},
    'package:mc_test_steps/environment/i_am_signed_in_as.dart': {
      'iAmSignedInAs',
    },
    'package:mc_test_steps/environment/milliseconds_pass.dart': {
      'millisecondsPass',
    },
    'package:mc_test_steps/environment/signs_in_just_before_the_app_sends.dart':
        {'signsInJustBeforeTheAppSends'},
    'package:mc_test_steps/environment/the_app_can_no_longer_write_to_storage.dart':
        {'theAppCanNoLongerWriteToStorage'},
    'package:mc_test_steps/environment/the_app_finishes_writing_to_storage.dart':
        {'theAppFinishesWritingToStorage'},
    'package:mc_test_steps/environment/the_app_finishes_writing_to_storage_never_showing.dart':
        {'theAppFinishesWritingToStorageNeverShowing'},
    'package:mc_test_steps/environment/the_device_locale_is.dart': {
      'theDeviceLocaleIs',
    },
    'package:mc_test_steps/environment/the_flag_is.dart': {'theFlagIs'},
    'package:mc_test_steps/environment/the_pseudolocale_is_active.dart': {
      'thePseudolocaleIsActive',
    },
    'package:mc_test_steps/environment/the_text_scale_is.dart': {
      'theTextScaleIs',
    },
    'package:mc_test_steps/interaction/i_cancel_the_dialog.dart': {
      'iCancelTheDialog',
    },
    'package:mc_test_steps/interaction/i_choose_in_the_sheet.dart': {
      'iChooseInTheSheet',
    },
    'package:mc_test_steps/interaction/i_confirm_the_dialog.dart': {
      'iConfirmTheDialog',
    },
    'package:mc_test_steps/interaction/i_press_search_on_the_keyboard.dart': {
      'iPressSearchOnTheKeyboard',
    },
    'package:mc_test_steps/interaction/i_pull_to_refresh.dart': {
      'iPullToRefresh',
    },
    'package:mc_test_steps/interaction/i_swipe_back.dart': {'iSwipeBack'},
    'package:mc_test_steps/interaction/i_tap.dart': {'iTap'},
    'package:mc_test_steps/interaction/i_tap_the_icon_button.dart': {
      'iTapTheIconButton',
    },
    'package:mc_test_steps/interaction/i_tap_twice_in_quick_succession.dart': {
      'iTapTwiceInQuickSuccession',
    },
    'package:mc_test_steps/interaction/i_type.dart': {'iType'},
    'package:mc_test_steps/interaction/i_type_one_character_at_a_time.dart': {
      'iTypeOneCharacterAtATime',
      'mcKeystrokeInterval',
    },
    'package:mc_test_steps/storage_io.dart': {'mcFinishStorageIo'},
  },
  'package:mc_test_utils/mc_test_utils.dart': {
    'package:mc_test_utils/backend_harness.dart': {
      'BackendFailure',
      'McBackendHarness',
      'McFixtureSets',
      'RecordedRequest',
      'matchesRequest',
    },
    'package:mc_test_utils/fixture_assets.dart': {
      'McFixtureAssetBundle',
      'mcFixtureAssetsDataLabel',
      'mcPrecacheFixtureImages',
    },
    'package:mc_test_utils/fonts.dart': {
      'mcFontsDataLabel',
      'mcLoadFonts',
      'mcRegisteredFontFamily',
    },
    'package:mc_test_utils/golden.dart': {
      'mcGoldenApp',
      'mcGoldenMatrix',
      'mcSetSurface',
    },
    'package:mc_test_utils/init_flow.dart': {'McTestApp', 'initFlow'},
    'package:mc_test_utils/mocks.dart': {
      'MockMonitoring',
      'createMockMonitoring',
    },
    'package:mc_test_utils/session.dart': {
      'McTestSession',
      'mcAppTestWidgets',
      'mcAwaitStorageIdle',
      'mcReferenceSurface',
      'mcRunThenCleanUp',
      'mcSettle',
      'mcSettleWithStorageIo',
      'mcTestWidgets',
      'mcUnmountAndAwaitStorage',
    },
    'package:mc_test_utils/test_container.dart': {
      'ExternalDouble',
      'McTestContainer',
    },
    'package:mc_test_utils/test_flags.dart': {'McTestFlags'},
  },
};
