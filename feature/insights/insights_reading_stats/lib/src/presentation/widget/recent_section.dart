import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insights_reading_stats/src/domain/model/insights_reading_stats.dart';
import 'package:insights_reading_stats/src/domain/model/insights_reading_stats_analytics.dart';
import 'package:insights_reading_stats/src/presentation/bloc/recent_bloc.dart';
import 'package:insights_reading_stats/src/presentation/widget/insights_reading_stats_section.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// The recent section: a horizontal carousel of `McMediaCard`s, one per
/// record; a tap hands the record over to the app.
class RecentSection extends StatelessWidget {
  const RecentSection({super.key});

  static const _section = InsightsReadingStatsSection.recent;
  static const double _cardWidth = 140;

  @override
  Widget build(BuildContext context) {
    final l10n = context.insightsReadingStatsL10n;
    final height = McMediaCard.heightFor(
      width: _cardWidth,
      textScaler: MediaQuery.textScalerOf(context),
    );
    return InsightsReadingStatsSectionFrame(
      section: _section,
      title: l10n.insightsReadingStatsRecent,
      child: BlocBuilder<RecentBloc, RecentState>(
        builder: (context, state) => state.when(
          loading: () => SectionSkeleton(
            section: _section,
            label: l10n.insightsReadingStatsSectionLoading(
              l10n.insightsReadingStatsRecent,
            ),
            height: height,
            itemWidth: _cardWidth,
          ),
          empty: () => SectionEmpty(
            section: _section,
            message: l10n.insightsReadingStatsRecentEmpty,
          ),
          failure: (error, _) => SectionError(
            section: _section,
            title: l10n.insightsReadingStatsRecentError,
            error: error,
            onRetry: () =>
                context.read<RecentBloc>().add(const RecentEvent.retry()),
          ),
          ready: (recent) => SectionCarousel(
            section: _section,
            height: height,
            itemWidth: _cardWidth,
            count: recent.length,
            itemBuilder: (context, i) => _VisitCard(visit: recent[i]),
          ),
        ),
      ),
    );
  }
}

class _VisitCard extends StatelessWidget {
  const _VisitCard({required this.visit});

  final Visit visit;

  @override
  Widget build(BuildContext context) => McMediaCard(
    key: ValueKey('insights_reading_stats.recent.${visit.id.value}'),
    title: visit.title,
    image: visit.picture,
    onTap: () => context.read<RecentBloc>().add(RecentEvent.open(visit)),
  );
}
