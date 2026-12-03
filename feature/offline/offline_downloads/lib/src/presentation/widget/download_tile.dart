// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:offline_downloads/src/domain/model/download.dart';
import 'package:offline_downloads/src/presentation/bloc/offline_downloads_bloc.dart';

/// One download in the grid: its title and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class DownloadTile extends StatelessWidget {
  const DownloadTile({required this.download, super.key});

  final Download download;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: download.title,
    image: download.cover,
    onTap: () => context.read<OfflineDownloadsBloc>().add(
      OfflineDownloadsEvent.preview(download),
    ),
  );
}
