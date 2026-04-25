import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:peliculas_app/models/models.dart';

class MoviesProvider extends ChangeNotifier {
  final String _apiKey = 'f7baea359ce18783053eda3ea74bc4cf';
  final String _baseUrl = 'api.themoviedb.org';
  final String _language = 'es-ES';

  List<Movie> onDisplayMovies = [];
  List<Movie> popularMovies = [];

  final Map<int, List<Cast>> movieCast = {};
  int _popularPage = 0;
  bool _isLoadingPopular = false;

  MoviesProvider() {
    getOnDisplayMovies();
    getPopularMovies();
  }

  Future<String> _getJsonData(
    String endpoint, {
    int page = 1,
    Map<String, String>? queryParams,
  }) async {
    final params = <String, String>{
      'api_key': _apiKey,
      'language': _language,
      'page': '$page',
      ...?queryParams,
    };

    final url = Uri.https(_baseUrl, endpoint, params);
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('No se pudo cargar informacion desde TheMovieDB.');
    }

    return response.body;
  }

  Future<void> getOnDisplayMovies() async {
    final jsonData = await _getJsonData('3/movie/now_playing');
    final nowPlayingResponse = NowPlayingResponse.fromJson(jsonData);

    onDisplayMovies = nowPlayingResponse.results;
    notifyListeners();
  }

  Future<void> getPopularMovies() async {
    if (_isLoadingPopular) return;

    _isLoadingPopular = true;
    _popularPage++;

    try {
      final jsonData = await _getJsonData(
        '3/movie/popular',
        page: _popularPage,
      );
      final popularResponse = PopularResponse.fromJson(jsonData);

      popularMovies = [...popularMovies, ...popularResponse.results];
      notifyListeners();
    } finally {
      _isLoadingPopular = false;
    }
  }

  Future<List<Cast>> getMovieCast(int movieId) async {
    if (movieCast.containsKey(movieId)) {
      return movieCast[movieId]!;
    }

    final jsonData = await _getJsonData('3/movie/$movieId/credits');
    final creditsResponse = CreditsResponse.fromJson(jsonData);

    movieCast[movieId] = creditsResponse.cast;
    return creditsResponse.cast;
  }

  Future<List<Movie>> searchMovies(String query) async {
    final cleanQuery = query.trim();
    if (cleanQuery.isEmpty) return [];

    final jsonData = await _getJsonData(
      '3/search/movie',
      queryParams: {'query': cleanQuery},
    );
    final popularResponse = PopularResponse.fromJson(jsonData);

    return popularResponse.results;
  }
}
