// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'community_review_compose_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class CommunityReviewComposeL10nDe extends CommunityReviewComposeL10n {
  CommunityReviewComposeL10nDe([String locale = 'de']) : super(locale);

  @override
  String get communityReviewComposeTitle => 'Rezension schreiben';

  @override
  String communityReviewComposeStep(int step, int total) {
    return 'Schritt $step von $total';
  }

  @override
  String get communityReviewComposeBack => 'Zurück';

  @override
  String get communityReviewComposeNext => 'Weiter';

  @override
  String get communityReviewComposeCreate => 'Rezension senden';

  @override
  String get communityReviewComposeBlockedHint => 'Fülle das Formular aus, um fortzufahren.';

  @override
  String get communityReviewComposeSessionEndedTitle => 'Du bist nicht mehr wie zuvor angemeldet';

  @override
  String get communityReviewComposeSessionEndedMessage => 'Das Konto hat sich geändert, deshalb wurde nichts mehr gespeichert.';

  @override
  String get communityReviewComposeSaving => 'Rezension wird gespeichert';

  @override
  String get communityReviewComposeHeadlineLabel => 'Überschrift';

  @override
  String get communityReviewComposeHeadlineRequired => 'Gib etwas ein.';

  @override
  String communityReviewComposeHeadlineTooLong(int max) {
    return 'Verwende höchstens $max Zeichen.';
  }

  @override
  String get communityReviewComposeHeadlineRefused => 'Das wurde nicht akzeptiert.';

  @override
  String get communityReviewComposeBodyLabel => 'Rezension';

  @override
  String get communityReviewComposeBodyRequired => 'Gib etwas ein.';

  @override
  String communityReviewComposeBodyTooLong(int max) {
    return 'Verwende höchstens $max Zeichen.';
  }

  @override
  String get communityReviewComposeBodyRefused => 'Das wurde nicht akzeptiert.';
}
