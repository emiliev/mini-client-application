import 'package:discovery_explore/src/domain/model/discovery_explore.dart';
import 'package:discovery_explore/src/domain/model/discovery_explore_analytics.dart';
import 'package:discovery_explore/src/presentation/bloc/creators_bloc.dart';
import 'package:discovery_explore/src/presentation/widget/discovery_explore_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// The creators section: a horizontal carousel of `McMediaCard`s, one per
/// record; a tap hands the record over to the app.
class CreatorsSection extends StatelessWidget {
  const CreatorsSection({super.key});

  static const _section = DiscoveryExploreSection.creators;
  static const double _cardWidth = 140;

  @override
  Widget build(BuildContext context) {
    final l10n = context.discoveryExploreL10n;
    final height = McMediaCard.heightFor(
      width: _cardWidth,
      textScaler: MediaQuery.textScalerOf(context),
    );
    return DiscoveryExploreSectionFrame(
      section: _section,
      title: l10n.discoveryExploreCreators,
      child: BlocBuilder<CreatorsBloc, CreatorsState>(
        builder: (context, state) => state.when(
          loading: () => SectionSkeleton(
            section: _section,
            label: l10n.discoveryExploreSectionLoading(
              l10n.discoveryExploreCreators,
            ),
            height: height,
            itemWidth: _cardWidth,
          ),
          empty: () => SectionEmpty(
            section: _section,
            message: l10n.discoveryExploreCreatorsEmpty,
          ),
          failure: (error, _) => SectionError(
            section: _section,
            title: l10n.discoveryExploreCreatorsError,
            error: error,
            onRetry: () =>
                context.read<CreatorsBloc>().add(const CreatorsEvent.retry()),
          ),
          ready: (creators) => SectionCarousel(
            section: _section,
            height: height,
            itemWidth: _cardWidth,
            count: creators.length,
            itemBuilder: (context, i) => _CreatorCard(creator: creators[i]),
          ),
        ),
      ),
    );
  }
}

class _CreatorCard extends StatelessWidget {
  const _CreatorCard({required this.creator});

  final Creator creator;

  @override
  Widget build(BuildContext context) => McMediaCard(
    key: ValueKey('discovery_explore.creators.${creator.id.value}'),
    title: creator.name,
    image: creator.portrait,
    onTap: () => context.read<CreatorsBloc>().add(CreatorsEvent.open(creator)),
  );
}
