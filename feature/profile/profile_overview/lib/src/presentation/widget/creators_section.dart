import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:profile_overview/src/domain/model/profile_overview.dart';
import 'package:profile_overview/src/domain/model/profile_overview_analytics.dart';
import 'package:profile_overview/src/presentation/bloc/creators_bloc.dart';
import 'package:profile_overview/src/presentation/widget/profile_overview_section.dart';

/// The creators section: a horizontal carousel of `McMediaCard`s, one per
/// record; a tap hands the record over to the app.
class CreatorsSection extends StatelessWidget {
  const CreatorsSection({super.key});

  static const _section = ProfileOverviewSection.creators;
  static const double _cardWidth = 140;

  @override
  Widget build(BuildContext context) {
    final l10n = context.profileOverviewL10n;
    final height = McMediaCard.heightFor(
      width: _cardWidth,
      textScaler: MediaQuery.textScalerOf(context),
    );
    return ProfileOverviewSectionFrame(
      section: _section,
      title: l10n.profileOverviewCreators,
      child: BlocBuilder<CreatorsBloc, CreatorsState>(
        builder: (context, state) => state.when(
          loading: () => SectionSkeleton(
            section: _section,
            label: l10n.profileOverviewSectionLoading(
              l10n.profileOverviewCreators,
            ),
            height: height,
            itemWidth: _cardWidth,
          ),
          empty: () => SectionEmpty(
            section: _section,
            message: l10n.profileOverviewCreatorsEmpty,
          ),
          failure: (error, _) => SectionError(
            section: _section,
            title: l10n.profileOverviewCreatorsError,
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
    key: ValueKey('profile_overview.creators.${creator.id.value}'),
    title: creator.name,
    image: creator.portrait,
    onTap: () => context.read<CreatorsBloc>().add(CreatorsEvent.open(creator)),
  );
}
