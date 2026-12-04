// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'news_bloc.dart';

/// A section's state (Tide's shape, R16).
@Freezed(copyWith: false)
sealed class NewsState with _$NewsState {
  const factory NewsState.loading() = _Loading;

  const factory NewsState.ready(List<Article> news) = _Ready;

  const factory NewsState.empty() = _Empty;

  @Implements<McFailureState>()
  const factory NewsState.failure(ApiFailure error, {StackTrace? stackTrace}) =
      _Failure;
}
