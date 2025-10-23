part of 'pokemon_page_bloc.dart';

@freezed
sealed class PokemonPageState with _$PokemonPageState {
  const PokemonPageState._();

  const factory PokemonPageState({
    @Default(AsyncData()) AsyncData<Pagination> paginationState,
  }) = _PokemonPageState;

  factory PokemonPageState.initial() => PokemonPageState();
}
