// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:series_issues/src/domain/model/issue.dart';
import 'package:series_issues/src/presentation/bloc/series_issues_bloc.dart';

/// One issue in the grid: its title and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class IssueTile extends StatelessWidget {
  const IssueTile({required this.issue, super.key});

  final Issue issue;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: issue.title,
    image: issue.cover,
    onTap: () => context.read<SeriesIssuesBloc>().add(
      SeriesIssuesEvent.preview(issue),
    ),
  );
}
