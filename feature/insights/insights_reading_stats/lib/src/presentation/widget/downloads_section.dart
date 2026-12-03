import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insights_reading_stats/src/domain/model/insights_reading_stats.dart';
import 'package:insights_reading_stats/src/domain/model/insights_reading_stats_analytics.dart';
import 'package:insights_reading_stats/src/presentation/bloc/downloads_bloc.dart';
import 'package:insights_reading_stats/src/presentation/widget/insights_reading_stats_section.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// The downloads section: a horizontal carousel of `McMediaCard`s, one per
/// record; a tap hands the record over to the app.
class DownloadsSection extends StatelessWidget {
  const DownloadsSection({super.key});

  static const _section = InsightsReadingStatsSection.downloads;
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
      title: l10n.insightsReadingStatsDownloads,
      child: BlocBuilder<DownloadsBloc, DownloadsState>(
        builder: (context, state) => state.when(
          loading: () => SectionSkeleton(
            section: _section,
            label: l10n.insightsReadingStatsSectionLoading(
              l10n.insightsReadingStatsDownloads,
            ),
            height: height,
            itemWidth: _cardWidth,
          ),
          empty: () => SectionEmpty(
            section: _section,
            message: l10n.insightsReadingStatsDownloadsEmpty,
          ),
          failure: (error, _) => SectionError(
            section: _section,
            title: l10n.insightsReadingStatsDownloadsError,
            error: error,
            onRetry: () =>
                context.read<DownloadsBloc>().add(const DownloadsEvent.retry()),
          ),
          ready: (downloads) => SectionCarousel(
            section: _section,
            height: height,
            itemWidth: _cardWidth,
            count: downloads.length,
            itemBuilder: (context, i) => _DownloadCard(download: downloads[i]),
          ),
        ),
      ),
    );
  }
}

class _DownloadCard extends StatelessWidget {
  const _DownloadCard({required this.download});

  final Download download;

  @override
  Widget build(BuildContext context) => McMediaCard(
    key: ValueKey('insights_reading_stats.downloads.${download.id.value}'),
    title: download.title,
    image: download.cover,
    onTap: () =>
        context.read<DownloadsBloc>().add(DownloadsEvent.open(download)),
  );
}
