import 'package:flutter/material.dart';
import 'package:netflix_app/features/details/presentation/wedgets/more_like_this_custom_widget.dart';
import 'package:netflix_app/features/home/presentation/wedgets/now_playing.dart';
import 'package:netflix_app/features/home/presentation/wedgets/popular.dart';
import 'package:netflix_app/features/home/presentation/wedgets/top_rated.dart';

class MoreLikeThis extends StatelessWidget {
   MoreLikeThis({super.key});

   List  allMovies = [ ...NowPlaying.moviesImages ,...Popular.moviesImages,...TopRated.moviesImages];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 15,
      children: [
        Text('More Like This',style: TextStyle(
            fontSize: 16 ,fontWeight: FontWeight.w500,color: Colors.white ,fontFamily: 'NetflixSans'),),
        SizedBox(
          height: 288,
          width: 500,
          // child: GridView.builder(
          //     shrinkWrap: true,
          //     itemCount: allMovies.length,
          //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          //         crossAxisCount: 3,
          //         mainAxisSpacing: 10,
          //         crossAxisSpacing: 10,
          //         childAspectRatio: 0.7,
          //     ),
          //     itemBuilder:(context,index){
          //           return Image.asset(allMovies[index],fit: BoxFit.cover,);
          child: GridView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.all(0),
              itemCount: 4,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                mainAxisSpacing: 1,
                crossAxisSpacing: 1,
                childAspectRatio: 2.3,
              ),
              itemBuilder:(context,index){
                return MoreLikeThisCustomWidget();
              }
          ),
        )
      ],
    );
  }
}
