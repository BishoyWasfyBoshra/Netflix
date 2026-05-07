import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix_app/features/home/logic/cubit.dart';
import 'package:netflix_app/features/home/presentation/wedgets/now_playing.dart';
import 'package:netflix_app/features/home/presentation/wedgets/popular.dart';
import 'package:netflix_app/features/home/presentation/wedgets/top_rated.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
  create: (context) => HomeCubit()..getNowPlaying()..getPopular(),
  child: Scaffold(
      body: SafeArea(
          child:Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 20),
            child: Column(
              spacing: 16,
              children: [
                Row(
                  spacing: 18,
                  children: [
                    Text('For Saurabh Saini',style: TextStyle(color: Colors.white,
                        fontSize: 22,fontWeight: FontWeight.w500,fontFamily: 'NetflixSans'),),
                    SizedBox(
                      width: 72,
                    ),
                    InkWell(
                        onTap: (){},
                        child: Image.asset('assets/images/cast_icon.png',height: 18,width: 22,)
                    ),
                    InkWell(
                        onTap: (){},
                        child: Image.asset('assets/images/download_icon.png',height: 19,width: 18,)
                    ),
                    InkWell(
                        onTap: (){},
                        child: Image.asset('assets/images/search_icon.png',height: 20,width: 19.31,)
                    )
                  ],
                ),
                SizedBox(height: 2,),
                Row(
                  spacing: 8,
                  children: [
                    InkWell(onTap: (){},
                      borderRadius: BorderRadius.circular(24),
                      child: Container(
                        alignment: Alignment.center,
                        width:93 ,
                        height:33 ,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: Colors.white)),
                        child: Text('TV Show',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w500,color: Colors.white,fontFamily: 'NetflixSans'),),
                      ),
                    ),
                    InkWell(onTap: (){},
                      borderRadius: BorderRadius.circular(24),
                      child: Container(
                        alignment: Alignment.center,
                        width:76 ,
                        height:33 ,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: Colors.white)),
                        child: Text('Movies',style: TextStyle(fontSize: 13,
                            fontWeight: FontWeight.w500, color: Colors.white,fontFamily: 'NetflixSans'),),
                      ),
                    )

                  ],
                ),
                NowPlaying(),
                Popular(),
                TopRated(),
              ],
            ),
          ) )
    ),
);
  }
}