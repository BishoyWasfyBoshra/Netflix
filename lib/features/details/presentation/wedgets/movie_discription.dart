import 'package:flutter/material.dart';
import 'package:rich_readmore/rich_readmore.dart';

class MovieDiscription extends StatelessWidget {
  const MovieDiscription({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 1,
      children: [
        Text('Anweshippin Kandethum',style: TextStyle(fontSize: 16,
            fontWeight: FontWeight.w500,color: Colors.white,fontFamily:'NetflixSans'),),
        SizedBox(height: 5,),
        Row(
          spacing: 6,
          children: [
            Text('2024',style: TextStyle(fontSize: 13,
                fontWeight: FontWeight.w400,color: Colors.white,fontFamily: 'NetflixSans'),),
            Container(
              height: 16,
              width: 41,
              alignment: Alignment.center,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(2),
                color: Color.fromRGBO(61, 57, 58, 1),),
              child: Text('U/A 16+',style: TextStyle(fontSize: 8,
                  fontWeight: FontWeight.w500,color: Colors.white,fontFamily: 'NetflixSans'),),
            ),
            Text('2h 22m  ',style: TextStyle  (fontSize: 13,
                fontWeight: FontWeight.w400,color: Colors.white,fontFamily: 'NetflixSans'),),
            Container(
              height: 14.83,
              width: 18.74,
              alignment: Alignment.center,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(1.56),
                border: Border.all(color: Colors.white),),
              child: Text('HD',style: TextStyle(fontSize: 8,
                  fontWeight: FontWeight.w500,color: Colors.white,fontFamily: 'NetflixSans'),),
            ),

          ],
        ),
        SizedBox(height: 20,),
        Text('Wrongfully suspended while pursuing the culprit in a missing persons case, a cop seeks redemption - and justice - when he gets a new assignment.',
          style: TextStyle(fontSize: 13,fontWeight: FontWeight.w400,color: Colors.white,fontFamily: 'NetflixSans'),
        ),
        SizedBox(height: 1,),
        RichReadMoreText.fromString(
          text: 'Cast: Tovino Thomas, Siddique, Vineeth Thattil David ,Tovino Thomas, Siddique, Vineeth Thattil David ,Tovino Thomas, Siddique, Vineeth Thattil David',
          textStyle: TextStyle(color: Color.fromRGBO(255, 255, 255, 0.6),fontSize: 11 , fontWeight: FontWeight.w400,fontFamily: 'NetflixSans'),
          settings: LengthModeSettings(
            trimLength: 50,
            trimCollapsedText: ' ...More ',
            trimExpandedText: ' ...Less ',
            onPressReadMore: () {
            },
            onPressReadLess: () {
            },
            lessStyle: TextStyle(color: Color.fromRGBO(255, 255, 255, 0.6)),
            moreStyle: TextStyle(color: Color.fromRGBO(255, 255, 255, 0.6)),
          ),
        ),
        Text('Creator: Darwin Kuriakose',
          style: TextStyle(fontSize: 11,fontWeight: FontWeight.w400,color: Color.fromRGBO(255, 255, 255, 0.6),fontFamily: 'NetflixSans'),
        ),
        Row(
          spacing: 50,
          children: [
            Column(
              children: [
                IconButton(onPressed: (){}, icon: Icon(Icons.add),iconSize: 24,color: Colors.white,),
                Text('My List',style:TextStyle(fontSize: 9,fontWeight: FontWeight.w400,color: Colors.white,fontFamily: 'NetflixSans'),)
              ],
            ),
            Column(
              children: [
                IconButton(onPressed: (){}, icon: Icon(Icons.thumb_up_outlined),iconSize: 24,color: Colors.white,),
                Text('Rate',style:TextStyle(fontSize: 9,fontWeight: FontWeight.w400,color: Colors.white,fontFamily: 'NetflixSans'),)
              ],
            ),
            Column(
              children: [
                IconButton(onPressed: (){}, icon: Icon(Icons.send),iconSize: 24,color: Colors.white,),
                Text('Share',style:TextStyle(fontSize: 9,fontWeight: FontWeight.w400,color: Colors.white,fontFamily: 'NetflixSans'),)
              ],
            )
          ],
        ),
        Divider(height: 35,thickness: 4,endIndent: 270,
          color: Color.fromRGBO(229, 9, 20, 1),
        ),
      ],
    );
  }
}
