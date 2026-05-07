import 'package:flutter/material.dart';

class TopRated extends StatelessWidget {
  const TopRated({super.key});
  static final List<String> moviesImages = [
    'assets/images/movie2.png',
    'assets/images/movie3.png',
    'assets/images/movie5.png',
    'assets/images/movie6.png',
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
        SizedBox(
          height: 158,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: moviesImages.length,
            itemBuilder: (context,index){
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child:Image.asset(moviesImages[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}
