import 'package:built_collection/built_collection.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pokemon_page_event.dart';
part 'pokemon_page_state.dart';
part 'pokemon_page_bloc.freezed.dart';

class PokemonPageBloc
    extends ListenableBloc<PokemonPageEvent, PokemonPageState> {
  int _offset = 0;

  PokemonPageBloc({required PokemonService pokemonService})
    : super(PokemonPageState.initial()) {
    on<PokemonPageEvent>((event, emit) async {
      switch (event) {
        case _GetPokemon():
          if (state.paginationState.loading ||
              state.paginationState.value != null &&
                  state.paginationState.value!.next == null) {
            return;
          }

          emit(
            state.copyWith(
              paginationState: state.paginationState.copyWithLoading(),
            ),
          );

          final result = await pokemonService.getPokemon(offset: _offset);

          add(PokemonPageEvent.pokemonResult(result: result));

          break;
        case _PokemonResult(:final result):
          result.fold(
            (failure) {
              emit(
                state.copyWith(
                  paginationState: state.paginationState.copyWithData(),
                ),
              );
            },
            (pagination) {
              _offset += 10;

              final statePagination = state.paginationState.value;

              if (statePagination == null) {
                emit(
                  state.copyWith(
                    paginationState: state.paginationState.copyWithData(
                      data: right(pagination),
                    ),
                  ),
                );
              } else {
                emit(
                  state.copyWith(
                    paginationState: state.paginationState.copyWithData(
                      data: right(
                        (pagination as PaginationModel).rebuild(
                          (p0) => p0
                            ..results = ListBuilder([
                              ...statePagination.results,
                              ...pagination.results,
                            ]),
                        ),
                      ),
                    ),
                  ),
                );
              }
            },
          );
          break;
      }
    });

    getPokemon();
  }

  void getPokemon() {
    add(PokemonPageEvent.getPokemon());
  }
}
