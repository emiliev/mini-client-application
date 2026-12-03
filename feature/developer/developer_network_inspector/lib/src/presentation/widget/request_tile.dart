// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:developer_network_inspector/src/domain/model/request.dart';
import 'package:developer_network_inspector/src/presentation/bloc/developer_network_inspector_bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// One request in the grid: its name and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class RequestTile extends StatelessWidget {
  const RequestTile({required this.request, super.key});

  final Request request;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: request.name,
    image: request.icon,
    onTap: () => context.read<DeveloperNetworkInspectorBloc>().add(
      DeveloperNetworkInspectorEvent.preview(request),
    ),
  );
}
