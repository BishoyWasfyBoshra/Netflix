import 'package:flutter/cupertino.dart';

import '../../../home/presentation/wedgets/now_playing.dart';
import '../../../home/presentation/wedgets/popular.dart';
import '../../../home/presentation/wedgets/top_rated.dart';

class MoreLikeThisCustomWidget extends StatelessWidget {
  MoreLikeThisCustomWidget({super.key});
  List  allMoviesLists = [ NowPlaying.moviesImages ,Popular.moviesImages,TopRated.moviesImages,NowPlaying.moviesImages];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: allMoviesLists.length,
      itemBuilder: (context,index){
        return Image.asset(allMoviesLists[index][index]);
      },
    );
  }
}
