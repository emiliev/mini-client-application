import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:series_progress/src/domain/model/series_progress.dart';
import 'package:series_progress/src/domain/model/series_progress_analytics.dart';
import 'package:series_progress/src/presentation/bloc/creators_bloc.dart';
import 'package:series_progress/src/presentation/widget/series_progress_section.dart';

/// The creators section: a horizontal carousel of `McMediaCard`s, one per
/// record; a tap hands the record over to the app.
class CreatorsSection extends StatelessWidget {
  const CreatorsSection({super.key});

  static const _section = SeriesProgressSection.creators;
  static const double _cardWidth = 140;

  @override
  Widget build(BuildContext context) {
    final l10n = context.seriesProgressL10n;
    final height = McMediaCard.heightFor(
      width: _cardWidth,
      textScaler: MediaQuery.textScalerOf(context),
    );
    return SeriesProgressSectionFrame(
      section: _section,
      title: l10n.seriesProgressCreators,
      child: BlocBuilder<CreatorsBloc, CreatorsState>(
        builder: (context, state) => state.when(
          loading: () => SectionSkeleton(
            section: _section,
            label: l10n.seriesProgressSectionLoading(
              l10n.seriesProgressCreators,
            ),
            height: height,
            itemWidth: _cardWidth,
          ),
          empty: () => SectionEmpty(
            section: _section,
            message: l10n.seriesProgressCreatorsEmpty,
          ),
          failure: (error, _) => SectionError(
            section: _section,
            title: l10n.seriesProgressCreatorsError,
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
    key: ValueKey('series_progress.creators.${creator.id.value}'),
    title: creator.name,
    image: creator.portrait,
    onTap: () => context.read<CreatorsBloc>().add(CreatorsEvent.open(creator)),
  );
}
