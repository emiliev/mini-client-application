import 'package:characters_powers/src/domain/model/power.dart';
import 'package:characters_powers/src/l10n/characters_powers_l10n.dart';
import 'package:characters_powers/src/presentation/bloc/power_details_bloc.dart';
import 'package:characters_powers/src/presentation/bloc/power_favourite_bloc.dart';
import 'package:characters_powers/src/presentation/widget/failure_message.dart';
import 'package:characters_powers/src/presentation/widget/favourite_toggle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the details page's scrolling body, for tests.
const powerDetailsBodyKey = ValueKey<String>('characters_powers.body');

/// The details page: provides its blocs and nothing else (Tide).
class PowerDetailsPage extends StatelessWidget {
  const PowerDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookups in UI code (R17).
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => context.di<PowerDetailsBloc>()),
        BlocProvider(create: (context) => context.di<PowerFavouriteBloc>()),
      ],
      child: const _PowerDetailsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _PowerDetailsPageContent extends StatelessWidget {
  const _PowerDetailsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = CharactersPowersL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    return BlocBuilder<PowerDetailsBloc, PowerDetailsState>(
      builder: (context, state) => Scaffold(
        appBar: McAppBar(
          leading: const McFlowBackButton(),
          title: state.maybeWhen(
            success: (power) => power.name,
            orElse: () => l10n.charactersPowersTitle,
          ),
        ),
        body: state.when(
          loading: () => McLoading(semanticLabel: l10n.charactersPowersLoading),
          notFound: () => McEmptyView(
            title: l10n.charactersPowersNotFoundTitle,
            message: l10n.charactersPowersNotFoundMessage,
          ),
          failure: (error, _) => McErrorView(
            title: l10n.charactersPowersErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: () => context.read<PowerDetailsBloc>().add(
              const PowerDetailsEvent.load(),
            ),
          ),
          success: (power) => _Sections(power: power),
        ),
      ),
    );
  }
}

/// The loaded power, section by section.
class _Sections extends StatelessWidget {
  const _Sections({required this.power});

  final Power power;

  @override
  Widget build(BuildContext context) {
    return ListView(
      key: powerDetailsBodyKey,
      padding: const EdgeInsets.all(16),
      children: [
        const FavouriteToggle(),
      ],
    );
  }
}
