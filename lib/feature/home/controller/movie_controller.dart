import 'package:get/get.dart';
import 'package:movie_application/feature/home/models/recommend_model.dart';

class MovieController extends GetxController {
  final selectedMovie = Rxn<MovieModel>();

  void setSelectedMovie(MovieModel movie) {
    selectedMovie.value = movie;
  }
}
