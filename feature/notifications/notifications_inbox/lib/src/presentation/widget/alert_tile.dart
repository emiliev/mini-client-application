// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:notifications_inbox/src/domain/model/alert.dart';
import 'package:notifications_inbox/src/presentation/bloc/notifications_inbox_bloc.dart';

/// One alert in the grid: its headline and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class AlertTile extends StatelessWidget {
  const AlertTile({required this.alert, super.key});

  final Alert alert;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: alert.headline,
    image: alert.icon,
    onTap: () => context.read<NotificationsInboxBloc>().add(
      NotificationsInboxEvent.preview(alert),
    ),
  );
}
