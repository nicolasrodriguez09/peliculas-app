import 'package:flutter/material.dart';
import 'package:peliculas_app/models/models.dart';
import 'package:peliculas_app/providers/movies_provider.dart';
import 'package:provider/provider.dart';

class MovieSearchDelegate extends SearchDelegate<Movie?> {
  @override
  String get searchFieldLabel => 'Buscar pelicula';

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(onPressed: () => query = '', icon: const Icon(Icons.clear)),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () => close(context, null),
      icon: const Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _SearchResults(query: query, onSelected: _openMovie);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.trim().isEmpty) {
      return const Center(child: Icon(Icons.movie_filter_outlined, size: 80));
    }

    return _SearchResults(query: query, onSelected: _openMovie);
  }

  void _openMovie(BuildContext context, Movie movie) {
    final navigator = Navigator.of(context);
    close(context, movie);
    navigator.pushNamed('details', arguments: movie);
  }
}

class _SearchResults extends StatelessWidget {
  final String query;
  final void Function(BuildContext context, Movie movie) onSelected;

  const _SearchResults({required this.query, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    final moviesProvider = Provider.of<MoviesProvider>(context, listen: false);

    return FutureBuilder<List<Movie>>(
      future: moviesProvider.searchMovies(query),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final movies = snapshot.data!;

        if (movies.isEmpty) {
          return const Center(child: Text('Sin resultados'));
        }

        return ListView.builder(
          itemCount: movies.length,
          itemBuilder: (context, index) {
            final movie = movies[index];

            return ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: FadeInImage(
                  placeholder: const AssetImage('assets/no-image.jpg'),
                  image: NetworkImage(movie.fullPosterImg),
                  width: 50,
                  height: 70,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(movie.title),
              subtitle: Text(movie.originalTitle),
              onTap: () => onSelected(context, movie),
            );
          },
        );
      },
    );
  }
}
