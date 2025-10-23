part of 'pokemon_page_bloc.dart';

@freezed
sealed class PokemonPageEvent with _$PokemonPageEvent {
  const factory PokemonPageEvent.getPokemon() = _GetPokemon;
  const factory PokemonPageEvent.pokemonResult({
    required Either<Failure, Pagination> result,
  }) = _PokemonResult;
}
