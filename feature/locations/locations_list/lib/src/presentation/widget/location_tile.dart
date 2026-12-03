// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:locations_list/src/domain/model/location.dart';
import 'package:locations_list/src/presentation/bloc/locations_list_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// One location in the grid: its name and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class LocationTile extends StatelessWidget {
  const LocationTile({required this.location, super.key});

  final Location location;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: location.name,
    image: location.picture,
    onTap: () => context.read<LocationsListBloc>().add(
      LocationsListEvent.preview(location),
    ),
  );
}
