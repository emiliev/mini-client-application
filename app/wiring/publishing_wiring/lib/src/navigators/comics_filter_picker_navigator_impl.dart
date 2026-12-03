// Written once by `mcgen wire` (T-0074); from then on this file is yours
// (plan 02 section 2.8): map each intent of the feature to a location.

import 'package:app_core/app_core.dart';
import 'package:comics_filter_picker/comics_filter_picker.dart';
import 'package:injectable/injectable.dart';

/// comics_filter_picker's way out of the feature: its intents become routes. It
/// asks [routerRef] for the live router at each call. An intent with no
/// target yet opens the placeholder, labelled with its name (T-0087).
@LazySingleton(as: ComicsFilterPickerNavigator)
class ComicsFilterPickerNavigatorImpl implements ComicsFilterPickerNavigator {
  ComicsFilterPickerNavigatorImpl(this.routerRef);

  final RouterRef routerRef;
}
