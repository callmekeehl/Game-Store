import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:game_store/constants/colors.dart';
import 'package:game_store/models/game_model.dart';
import 'package:game_store/utils/screen_size.dart';
import 'package:game_store/widgets/detail_card.dart';

import '../widgets/bottom_bar.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.game});
  final Game game;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Container(
        height: AppMedia.height(context),
        width: AppMedia.width(context),
        decoration: BoxDecoration(
            color: purpleColor,
            gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                stops: [0.03, 0.5, 1],
                colors: [
                  violet,
                  darkBlue,
                  blackColor
                ]
            )
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: AppMedia.height(context) * 0.07,),
              Row(
                children: [
                  IconButton(
                      onPressed: (){
                        Navigator.pop(context);
                      },
                      icon: Icon(CupertinoIcons.back, color: whiteColor, size: 30,)
                  )
                ],
              ),
              SizedBox(height: AppMedia.height(context) * 0.03,),
              // GAME COVER
              Transform.scale(
                scale: 1.1,
                child: DetailCard(game: game),
              ),
              SizedBox(height: AppMedia.height(context) * 0.02,),
              Padding(
                 padding: EdgeInsets.symmetric(
                   horizontal: 10
                 ),
               child: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   // RATING ROW
                   Row(
                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                     children: [
                       Text(game.name, style: TextStyle(color: whiteColor, fontSize: 25, fontWeight: FontWeight.bold),),
                       Column(
                         crossAxisAlignment: CrossAxisAlignment.end,
                         children: [
                           Row(
                             children: [
                               ...List.generate(5, (context) {
                                 return SvgPicture.asset("assets/icons/star.svg", color: pinkColor,);
                               })
                             ],
                           ),
                           Text("${game.reviews} Reviews", style: TextStyle(color: whiteColor.withOpacity(0.4)),),
                         ],
                       )
                     ],
                   ),
                   SizedBox(height: AppMedia.height(context) * 0.04,),

                   //Game Description
                   Text(game.desc, style: TextStyle(color: whiteColor.withOpacity(0.4)),),
                   SizedBox(height: AppMedia.height(context) * 0.04,),

                   // GAME PICS
                   Row(
                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                     children: [
                       Container(
                         height: AppMedia.height(context) * 0.2,
                         width: AppMedia.width(context) * 0.44,
                         decoration: BoxDecoration(
                           color: Colors.grey,
                           borderRadius: BorderRadius.circular(30),
                           image: DecorationImage(image: AssetImage(game.ex1), fit: BoxFit.cover)
                         ),
                       ),
                       Container(
                         height: AppMedia.height(context) * 0.2,
                         width: AppMedia.width(context) * 0.44,
                         decoration: BoxDecoration(
                             color: Colors.grey,
                             borderRadius: BorderRadius.circular(30),
                             image: DecorationImage(image: AssetImage(game.ex2), fit: BoxFit.cover)
                         ),
                       )
                     ],
                   ),

                   SizedBox(height: AppMedia.height(context) * 0.15,),

                 ],
               ),
             )
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomBar(),
    );
  }
}
