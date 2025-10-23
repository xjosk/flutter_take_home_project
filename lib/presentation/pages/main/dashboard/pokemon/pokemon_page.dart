import 'package:auto_route/auto_route.dart';
import 'package:built_collection/built_collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

@RoutePage()
class PokemonPage extends StatefulWidget {
  const PokemonPage({super.key});

  @override
  State<PokemonPage> createState() => _PokemonPageState();
}

class _PokemonPageState extends State<PokemonPage> {
  late final PokemonPageBloc _pageBloc;

  final _scrollController = ScrollController();

  @override
  void initState() {
    _pageBloc = PokemonPageBloc(pokemonService: getIt());
    _scrollController.addListener(_scrollListener);

    super.initState();
  }

  void _scrollListener() {
    if (_scrollController.offset ==
        _scrollController.position.maxScrollExtent) {
      _pageBloc.getPokemon();
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _pageBloc,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text('Pokemon'),
        ),
        body: BlocBuilder<PokemonPageBloc, PokemonPageState>(
          builder: (context, state) {
            return AsyncDataBuilder(
              data: state.paginationState,
              onData: (_, pagination) {
                final results = pagination.results;
                return _buildScrollContent(results: results, state: state);
              },
              onLoading: (_, pagination) => _buildScrollContent(
                results: pagination?.results,
                state: state,
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildScrollContent({
    BuiltList<Pokemon>? results,
    required PokemonPageState state,
  }) {
    return CustomScrollView(
      controller: _scrollController,
      slivers: [
        if (results != null)
          SliverPadding(
            padding: EdgeInsets.all(16),
            sliver: SliverGrid.builder(
              itemCount: results.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: 150,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemBuilder: (_, index) {
                final pokemon = results[index];
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: pokemon.backgroundColor,
                  ),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Image.network(pokemon.image, fit: BoxFit.cover),
                      ),

                      Positioned(
                        bottom: 12,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(4),
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 5,
                                  spreadRadius: 1,
                                  color: Colors.grey,
                                  offset: Offset.zero,
                                ),
                              ],
                            ),
                            child: Text(
                              pokemon.name,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        if (state.paginationState.loading ||
            state.paginationState.value?.next != null)
          SliverPadding(
            padding: EdgeInsets.only(left: 16, right: 16, bottom: 16),
            sliver: SliverToBoxAdapter(
              child: Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Shimmer(
                        color: Colors.grey,
                        child: SizedBox.fromSize(size: Size.fromHeight(150)),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Shimmer(
                        color: Colors.grey,
                        child: SizedBox.fromSize(size: Size.fromHeight(150)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
