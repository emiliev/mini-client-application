import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';
import 'package:profile_avatar_picker/src/domain/model/avatar.dart';
import 'package:profile_avatar_picker/src/l10n/profile_avatar_picker_l10n.dart';
import 'package:profile_avatar_picker/src/presentation/bloc/avatar_details_bloc.dart';
import 'package:profile_avatar_picker/src/presentation/bloc/avatar_favourite_bloc.dart';
import 'package:profile_avatar_picker/src/presentation/widget/failure_message.dart';
import 'package:profile_avatar_picker/src/presentation/widget/favourite_toggle.dart';

/// Key of the details page's scrolling body, for tests.
const avatarDetailsBodyKey = ValueKey<String>('profile_avatar_picker.body');

/// The details page: provides its blocs and nothing else (Tide).
class AvatarDetailsPage extends StatelessWidget {
  const AvatarDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookups in UI code (R17).
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => context.di<AvatarDetailsBloc>()),
        BlocProvider(create: (context) => context.di<AvatarFavouriteBloc>()),
      ],
      child: const _AvatarDetailsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _AvatarDetailsPageContent extends StatelessWidget {
  const _AvatarDetailsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = ProfileAvatarPickerL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    return BlocBuilder<AvatarDetailsBloc, AvatarDetailsState>(
      builder: (context, state) => Scaffold(
        appBar: McAppBar(
          leading: const McFlowBackButton(),
          title: state.maybeWhen(
            success: (avatar) => avatar.name,
            orElse: () => l10n.profileAvatarPickerTitle,
          ),
        ),
        body: state.when(
          loading: () =>
              McLoading(semanticLabel: l10n.profileAvatarPickerLoading),
          notFound: () => McEmptyView(
            title: l10n.profileAvatarPickerNotFoundTitle,
            message: l10n.profileAvatarPickerNotFoundMessage,
          ),
          failure: (error, _) => McErrorView(
            title: l10n.profileAvatarPickerErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: () => context.read<AvatarDetailsBloc>().add(
              const AvatarDetailsEvent.load(),
            ),
          ),
          success: (avatar) => _Sections(avatar: avatar),
        ),
      ),
    );
  }
}

/// The loaded avatar, section by section.
class _Sections extends StatelessWidget {
  const _Sections({required this.avatar});

  final Avatar avatar;

  @override
  Widget build(BuildContext context) {
    return ListView(
      key: avatarDetailsBodyKey,
      padding: const EdgeInsets.all(16),
      children: [
        const FavouriteToggle(),
      ],
    );
  }
}
