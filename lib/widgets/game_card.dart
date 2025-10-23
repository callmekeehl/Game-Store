import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';
import 'package:game_store/models/game_model.dart';
import 'package:game_store/screens/detail_screen.dart';
import 'package:page_transition/page_transition.dart';

import '../constants/colors.dart';
import '../utils/screen_size.dart';

class GameCard extends StatelessWidget {
  const GameCard({super.key, required this.game});
  final Game game;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(
            context, 
            PageTransition(
                type: PageTransitionType.rotate,
              alignment: Alignment.center,
              duration: Duration(milliseconds: 400),
              child: DetailScreen(game: game)
            )
        );
      },
      child: Container(
          height: AppMedia.height(context) * 0.5,
          width: AppMedia.height(context),
          child: Center(
            child: Stack(
              children: [
                // Size Container
                SizedBox(
                  height: AppMedia.height(context) * 0.5,
                  width: AppMedia.width(context) * 0.8,
                ),
                // Image AND THE GRADIENT CONTAINER
                Positioned(
                    top: 0,
                    child: Container(
                      height: AppMedia.height(context) * 0.4,
                      width: AppMedia.width(context) * 0.8,
                      decoration: BoxDecoration(
                          color: pinkColor,
                          gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: game.colors
                          ),
                          borderRadius: BorderRadius.circular(50),
                          image: DecorationImage(image: AssetImage(game.pic1), fit: BoxFit.cover)
                      ),
                    )
                ),

                // Overlapping card
                Positioned(
                    left: AppMedia.width(context) * 0.075,
                    bottom: AppMedia.height(context) * 0.03,
                    child: Container(
                      height: AppMedia.height(context) * 0.09,
                      width: AppMedia.width(context) * 0.65,
                      decoration: BoxDecoration(
                          color: cardColor.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(50)
                      ),
                    )
                ),
                Positioned(
                    left: AppMedia.width(context) * 0.12,
                    bottom: AppMedia.height(context) * 0.015,
                    child: Container(
                      height: AppMedia.height(context) * 0.09,
                      width: AppMedia.width(context) * 0.55,
                      decoration: BoxDecoration(
                          color: cardColor.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(50)
                      ),
                    )
                ),


                // Next Button
                Positioned(
                    left: AppMedia.width(context) * 0.05,
                    bottom: AppMedia.height(context) * 0.05,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(
                            sigmaX: 10,
                            sigmaY: 10,
                            tileMode: TileMode.clamp
                        ),
                        child: Container(
                            padding: EdgeInsets.all(10),
                            height: AppMedia.height(context) * 0.09,
                            width: AppMedia.width(context) * 0.7,
                            decoration: BoxDecoration(
                              color: cardColor.withOpacity(0.65),
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(game.name, style: TextStyle(color: whiteColor, fontSize: 23, fontWeight: FontWeight.bold),),
                                      Text(game.type, style: TextStyle(color: whiteColor.withOpacity(0.4)),)
                                    ],
                                  ),
                                  Container(
                                    padding: EdgeInsets.all(1),
                                    height: 33,
                                    width: 33,
                                    child: SvgPicture.asset("assets/icons/next.svg", color: whiteColor,),
                                  )
                                ],
                              ),
                            )
                        ),
                      ),
                    )
                ),


              ],
            ),
          )
      ),
    );
  }
}
