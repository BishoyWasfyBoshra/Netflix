import 'package:netflix_app/features/home/data/movie_model.dart';

class HomeStates {}

class HomeInitialState extends HomeStates {}

class HomeLoadingState extends HomeStates {}

class HomeSuccessState extends HomeStates {
  MovieModel? nowPlayingMovies ;
  MovieModel? popularMovies ;
  HomeSuccessState({this.nowPlayingMovies,this.popularMovies});
}

class HomeErrorState extends HomeStates {
  final String errorMessage ;

  HomeErrorState({required this.errorMessage});
}