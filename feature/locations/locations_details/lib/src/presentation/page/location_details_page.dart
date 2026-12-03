import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:locations_details/src/domain/model/location.dart';
import 'package:locations_details/src/l10n/locations_details_l10n.dart';
import 'package:locations_details/src/presentation/bloc/location_details_bloc.dart';
import 'package:locations_details/src/presentation/bloc/location_favourite_bloc.dart';
import 'package:locations_details/src/presentation/widget/failure_message.dart';
import 'package:locations_details/src/presentation/widget/favourite_toggle.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the details page's scrolling body, for tests.
const locationDetailsBodyKey = ValueKey<String>('locations_details.body');

/// The details page: provides its blocs and nothing else (Tide).
class LocationDetailsPage extends StatelessWidget {
  const LocationDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookups in UI code (R17).
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => context.di<LocationDetailsBloc>()),
        BlocProvider(create: (context) => context.di<LocationFavouriteBloc>()),
      ],
      child: const _LocationDetailsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _LocationDetailsPageContent extends StatelessWidget {
  const _LocationDetailsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = LocationsDetailsL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    return BlocBuilder<LocationDetailsBloc, LocationDetailsState>(
      builder: (context, state) => Scaffold(
        appBar: McAppBar(
          leading: const McFlowBackButton(),
          title: state.maybeWhen(
            success: (location) => location.name,
            orElse: () => l10n.locationsDetailsTitle,
          ),
        ),
        body: state.when(
          loading: () => McLoading(semanticLabel: l10n.locationsDetailsLoading),
          notFound: () => McEmptyView(
            title: l10n.locationsDetailsNotFoundTitle,
            message: l10n.locationsDetailsNotFoundMessage,
          ),
          failure: (error, _) => McErrorView(
            title: l10n.locationsDetailsErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: () => context.read<LocationDetailsBloc>().add(
              const LocationDetailsEvent.load(),
            ),
          ),
          success: (location) => _Sections(location: location),
        ),
      ),
    );
  }
}

/// The loaded location, section by section.
class _Sections extends StatelessWidget {
  const _Sections({required this.location});

  final Location location;

  @override
  Widget build(BuildContext context) {
    return ListView(
      key: locationDetailsBodyKey,
      padding: const EdgeInsets.all(16),
      children: [
        const FavouriteToggle(),
      ],
    );
  }
}
