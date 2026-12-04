import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:help_center/src/domain/model/topic.dart';
import 'package:help_center/src/presentation/bloc/help_center_bloc.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_media/mc_media.dart';

/// A result's thumbnail, portrait (3:4).
const double topicResultArtWidth = 36;
const double topicResultArtHeight = 48;

/// The key of [topic]'s row, for tests: `help_center.result.<id>`.
ValueKey<String> topicResultKey(Topic topic) =>
    ValueKey<String>('help_center.result.${topic.id.value}');

/// One result: its art and its title. A tap hands it over to the app
/// (through the bloc).
class TopicResultTile extends StatelessWidget {
  const TopicResultTile({required this.topic, super.key});

  final Topic topic;

  @override
  Widget build(BuildContext context) => ListTile(
    key: topicResultKey(topic),
    leading: McImage(
      image: topic.picture,
      variant: ImageVariant.portraitSmall,
      width: topicResultArtWidth,
      height: topicResultArtHeight,
    ),
    title: Text(topic.title),
    trailing: const Icon(Icons.chevron_right),
    onTap: () => context.read<HelpCenterBloc>().add(
      HelpCenterEvent.open(topic.id),
    ),
  );
}
