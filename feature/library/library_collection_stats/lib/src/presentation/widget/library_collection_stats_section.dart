import 'package:flutter/material.dart';
import 'package:library_collection_stats/src/domain/model/library_collection_stats_analytics.dart';
import 'package:library_collection_stats/src/l10n/library_collection_stats_l10n.dart';
import 'package:library_collection_stats/src/presentation/widget/failure_message.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_ds_theme/mc_ds_theme.dart';
import 'package:mc_ds_tokens/mc_ds_tokens.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// The keys of a section and of its parts, for tests and the e2e journey
/// (`library_collection_stats.<section>`, `.skeleton`, `.error`, `.empty`, `.content`).
ValueKey<String> sectionKey(LibraryCollectionStatsSection section) =>
    ValueKey('library_collection_stats.${section.wireName}');

ValueKey<String> sectionPartKey(
  LibraryCollectionStatsSection section,
  String part,
) => ValueKey('library_collection_stats.${section.wireName}.$part');

/// One section of the page: its header, then whichever of its own states it
/// is in. Each section has its own skeleton, error card and empty line, so a
/// section that loads or fails never changes another.
class LibraryCollectionStatsSectionFrame extends StatelessWidget {
  const LibraryCollectionStatsSectionFrame({
    required this.section,
    required this.title,
    required this.child,
    super.key,
  });

  final LibraryCollectionStatsSection section;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) => Column(
    key: sectionKey(section),
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      McSectionHeader(title: title),
      child,
    ],
  );
}

/// A section's skeleton while it loads: grey blocks of the content's shape,
/// announced once to a screen reader.
class SectionSkeleton extends StatelessWidget {
  const SectionSkeleton({
    required this.section,
    required this.label,
    required this.height,
    required this.itemWidth,
    super.key,
  });

  final LibraryCollectionStatsSection section;

  /// "Loading teams", for a screen reader.
  final String label;

  final double height;

  /// The width of one block of the carousel.
  final double itemWidth;

  @override
  Widget build(BuildContext context) {
    final color = context.mcPalette.surfaceVariant;
    return Semantics(
      key: sectionPartKey(section, 'skeleton'),
      label: label,
      liveRegion: true,
      container: true,
      excludeSemantics: true,
      child: Padding(
        padding: McInsets.horizontal,
        child: SizedBox(
          height: height,
          child: ClipRect(
            child: OverflowBox(
              alignment: AlignmentDirectional.centerStart,
              maxWidth: double.infinity,
              child: Row(
                children: [
                  for (var i = 0; i < 4; i++) ...[
                    if (i > 0) const SizedBox(width: McSpacing.md),
                    SizedBox(
                      width: itemWidth,
                      height: height,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: McRadius.mdAll,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A section's own error card: what failed, why (the shared error copy) and
/// a Retry that reloads this section only.
class SectionError extends StatelessWidget {
  const SectionError({
    required this.section,
    required this.title,
    required this.error,
    required this.onRetry,
    super.key,
  });

  final LibraryCollectionStatsSection section;
  final String title;
  final ApiFailure error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final core = McL10nCoreL10n.of(context);
    final p = context.mcPalette;
    final text = Theme.of(context).textTheme;
    return Padding(
      key: sectionPartKey(section, 'error'),
      padding: McInsets.horizontal,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: p.surface,
          borderRadius: McRadius.mdAll,
          border: Border.all(color: p.error),
        ),
        child: Padding(
          padding: McInsets.card,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                liveRegion: true,
                child: Text(
                  title,
                  style: text.labelLarge?.copyWith(color: p.error),
                ),
              ),
              const McGap.xs(),
              Text(failureMessage(error, core), style: text.bodySmall),
              const McGap.sm(),
              McButton(
                label: core.commonRetry,
                variant: McButtonVariant.secondary,
                onPressed: onRetry,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A section with nothing to show: one quiet line.
class SectionEmpty extends StatelessWidget {
  const SectionEmpty({required this.section, required this.message, super.key});

  final LibraryCollectionStatsSection section;
  final String message;

  @override
  Widget build(BuildContext context) => Padding(
    key: sectionPartKey(section, 'empty'),
    padding: McInsets.horizontal,
    child: Text(message, style: Theme.of(context).textTheme.bodyMedium),
  );
}

/// A horizontal carousel of [count] items [itemWidth] wide and [height]
/// tall (the height follows the text scale; see the callers).
class SectionCarousel extends StatelessWidget {
  const SectionCarousel({
    required this.section,
    required this.height,
    required this.itemWidth,
    required this.count,
    required this.itemBuilder,
    super.key,
  });

  final LibraryCollectionStatsSection section;
  final double height;
  final double itemWidth;
  final int count;
  final IndexedWidgetBuilder itemBuilder;

  @override
  Widget build(BuildContext context) => SizedBox(
    key: sectionPartKey(section, 'content'),
    height: height,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: McInsets.horizontal,
      itemCount: count,
      separatorBuilder: (_, _) => const SizedBox(width: McSpacing.md),
      itemBuilder: (context, index) =>
          SizedBox(width: itemWidth, child: itemBuilder(context, index)),
    ),
  );
}

/// A shared shorthand for the feature's strings.
extension LibraryCollectionStatsL10nContext on BuildContext {
  LibraryCollectionStatsL10n get libraryCollectionStatsL10n =>
      LibraryCollectionStatsL10n.of(this);
}
