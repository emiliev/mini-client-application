import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:series_progress/src/domain/model/series_progress.dart';
import 'package:series_progress/src/domain/model/series_progress_analytics.dart';
import 'package:series_progress/src/presentation/bloc/following_bloc.dart';
import 'package:series_progress/src/presentation/widget/series_progress_section.dart';

/// The following section: a horizontal carousel of `McMediaCard`s, one per
/// record; a tap hands the record over to the app.
class FollowingSection extends StatelessWidget {
  const FollowingSection({super.key});

  static const _section = SeriesProgressSection.following;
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
      title: l10n.seriesProgressFollowing,
      child: BlocBuilder<FollowingBloc, FollowingState>(
        builder: (context, state) => state.when(
          loading: () => SectionSkeleton(
            section: _section,
            label: l10n.seriesProgressSectionLoading(
              l10n.seriesProgressFollowing,
            ),
            height: height,
            itemWidth: _cardWidth,
          ),
          empty: () => SectionEmpty(
            section: _section,
            message: l10n.seriesProgressFollowingEmpty,
          ),
          failure: (error, _) => SectionError(
            section: _section,
            title: l10n.seriesProgressFollowingError,
            error: error,
            onRetry: () =>
                context.read<FollowingBloc>().add(const FollowingEvent.retry()),
          ),
          ready: (following) => SectionCarousel(
            section: _section,
            height: height,
            itemWidth: _cardWidth,
            count: following.length,
            itemBuilder: (context, i) => _RunCard(run: following[i]),
          ),
        ),
      ),
    );
  }
}

class _RunCard extends StatelessWidget {
  const _RunCard({required this.run});

  final Run run;

  @override
  Widget build(BuildContext context) => McMediaCard(
    key: ValueKey('series_progress.following.${run.id.value}'),
    title: run.title,
    image: run.cover,
    onTap: () => context.read<FollowingBloc>().add(FollowingEvent.open(run)),
  );
}
