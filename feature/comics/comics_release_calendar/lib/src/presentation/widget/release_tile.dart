// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:comics_release_calendar/src/domain/model/release.dart';
import 'package:comics_release_calendar/src/presentation/bloc/comics_release_calendar_bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// One release in the grid: its title and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class ReleaseTile extends StatelessWidget {
  const ReleaseTile({required this.release, super.key});

  final Release release;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: release.title,
    image: release.banner,
    onTap: () => context.read<ComicsReleaseCalendarBloc>().add(
      ComicsReleaseCalendarEvent.preview(release),
    ),
  );
}
