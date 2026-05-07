  import 'package:flutter/material.dart';
import 'package:netflix_app/features/details/presentation/wedgets/more_like_this.dart';
import 'package:netflix_app/features/details/presentation/wedgets/movie_discription.dart';

  class MovieDetails extends StatelessWidget {
    const MovieDetails({super.key});

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        body: SafeArea(
          child: Stack (
            children: [
              SingleChildScrollView(
                child: Column(
                  children: [
                    Image.asset('assets/images/details_movie.png',fit: BoxFit.cover,width: double.infinity,),
                    Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 15),
                      child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MovieDiscription(),
                          MoreLikeThis(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: IgnorePointer(
                  child: Container(
                    height: 100,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black12,
                            Colors.black,]
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
  }
