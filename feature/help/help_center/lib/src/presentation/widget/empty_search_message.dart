import 'package:help_center/src/l10n/help_center_l10n.dart';

/// What the empty view says when nothing matched [query]. Shared by the
/// `empty` state and the paged list's own empty view.
String emptySearchMessage(HelpCenterL10n l10n, String query) =>
    l10n.helpCenterEmptyMessage(query);
