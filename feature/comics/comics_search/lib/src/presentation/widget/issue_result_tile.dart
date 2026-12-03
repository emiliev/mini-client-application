import 'package:comics_search/src/domain/model/issue.dart';
import 'package:comics_search/src/presentation/bloc/comics_search_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_media/mc_media.dart';

/// A result's thumbnail, portrait (3:4).
const double issueResultArtWidth = 36;
const double issueResultArtHeight = 48;

/// The key of [issue]'s row, for tests: `comics_search.result.<id>`.
ValueKey<String> issueResultKey(Issue issue) =>
    ValueKey<String>('comics_search.result.${issue.id.value}');

/// One result: its art and its title. A tap hands it over to the app
/// (through the bloc).
class IssueResultTile extends StatelessWidget {
  const IssueResultTile({required this.issue, super.key});

  final Issue issue;

  @override
  Widget build(BuildContext context) => ListTile(
    key: issueResultKey(issue),
    leading: McImage(
      image: issue.cover,
      variant: ImageVariant.portraitSmall,
      width: issueResultArtWidth,
      height: issueResultArtHeight,
    ),
    title: Text(issue.title),
    trailing: const Icon(Icons.chevron_right),
    onTap: () => context.read<ComicsSearchBloc>().add(
      ComicsSearchEvent.open(issue.id),
    ),
  );
}
