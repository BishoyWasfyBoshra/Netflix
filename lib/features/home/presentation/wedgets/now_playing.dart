import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix_app/features/details/presentation/screen/movie_details.dart';
import 'package:netflix_app/features/home/logic/cubit.dart';
import 'package:netflix_app/features/home/logic/states.dart';

class NowPlaying extends StatelessWidget {
  const NowPlaying({super.key});
  static final List<String> moviesImages = [
    'assets/images/movie_image.png',
    'assets/images/movie5.png',
    'assets/images/movie6.png',
    'assets/images/movie2.png',
    'assets/images/movie3.png',
    'assets/images/movie7.png',
    'assets/images/movie9.png'
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 18,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Now playing',style: TextStyle(color: Colors.white,
            fontSize: 16,fontWeight: FontWeight.w400,fontFamily: 'NetflixSans'),),
        BlocBuilder<HomeCubit, HomeStates>(
          builder: (context, state) {
            if (state is HomeLoadingState) {
              return CircularProgressIndicator();
            }else if (state is HomeSuccessState){
              return SizedBox(
                height: 158,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 15,
                  itemBuilder: (context,index){
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child:InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>MovieDetails()));
                          },
                        child: Image.network('https://image.tmdb.org/t/p/w500${state.nowPlayingMovies!.results![index].posterPath!}'),
                      ),
                    );
                    },
                ),
              );
            }else if (state is HomeErrorState){
              return Text(state.errorMessage);
            }
            return SizedBox();
            },
        ),
      ],
    );
  }
}
