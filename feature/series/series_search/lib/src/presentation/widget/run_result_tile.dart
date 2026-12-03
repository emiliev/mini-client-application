import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_media/mc_media.dart';
import 'package:series_search/src/domain/model/run.dart';
import 'package:series_search/src/presentation/bloc/series_search_bloc.dart';

/// A result's thumbnail, portrait (3:4).
const double runResultArtWidth = 36;
const double runResultArtHeight = 48;

/// The key of [run]'s row, for tests: `series_search.result.<id>`.
ValueKey<String> runResultKey(Run run) =>
    ValueKey<String>('series_search.result.${run.id.value}');

/// One result: its art and its title. A tap hands it over to the app
/// (through the bloc).
class RunResultTile extends StatelessWidget {
  const RunResultTile({required this.run, super.key});

  final Run run;

  @override
  Widget build(BuildContext context) => ListTile(
    key: runResultKey(run),
    leading: McImage(
      image: run.cover,
      variant: ImageVariant.portraitSmall,
      width: runResultArtWidth,
      height: runResultArtHeight,
    ),
    title: Text(run.title),
    trailing: const Icon(Icons.chevron_right),
    onTap: () => context.read<SeriesSearchBloc>().add(
      SeriesSearchEvent.open(run.id),
    ),
  );
}
