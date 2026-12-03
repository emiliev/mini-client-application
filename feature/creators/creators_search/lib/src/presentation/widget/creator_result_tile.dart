import 'package:creators_search/src/domain/model/creator.dart';
import 'package:creators_search/src/presentation/bloc/creators_search_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_media/mc_media.dart';

/// A result's thumbnail, portrait (3:4).
const double creatorResultArtWidth = 36;
const double creatorResultArtHeight = 48;

/// The key of [creator]'s row, for tests: `creators_search.result.<id>`.
ValueKey<String> creatorResultKey(Creator creator) =>
    ValueKey<String>('creators_search.result.${creator.id.value}');

/// One result: its art and its name. A tap hands it over to the app
/// (through the bloc).
class CreatorResultTile extends StatelessWidget {
  const CreatorResultTile({required this.creator, super.key});

  final Creator creator;

  @override
  Widget build(BuildContext context) => ListTile(
    key: creatorResultKey(creator),
    leading: McImage(
      image: creator.portrait,
      variant: ImageVariant.portraitSmall,
      width: creatorResultArtWidth,
      height: creatorResultArtHeight,
    ),
    title: Text(creator.name),
    trailing: const Icon(Icons.chevron_right),
    onTap: () => context.read<CreatorsSearchBloc>().add(
      CreatorsSearchEvent.open(creator.id),
    ),
  );
}
