import 'package:flutter_test/flutter_test.dart';
import 'package:peliculas_app/models/models.dart';

void main() {
  test('Movie builds full TheMovieDB image urls', () {
    final movie = Movie(
      adult: false,
      backdropPath: '/backdrop.jpg',
      genreIds: const [12],
      id: 1,
      originalLanguage: 'en',
      originalTitle: 'Original title',
      overview: 'Overview',
      popularity: 10,
      posterPath: '/poster.jpg',
      releaseDate: '2026-01-01',
      title: 'Title',
      video: false,
      voteAverage: 8.5,
      voteCount: 100,
    );

    expect(movie.fullPosterImg, 'https://image.tmdb.org/t/p/w500/poster.jpg');
    expect(
      movie.fullBackdropPath,
      'https://image.tmdb.org/t/p/w500/backdrop.jpg',
    );
  });
}
