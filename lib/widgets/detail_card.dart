import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';
import 'package:game_store/models/game_model.dart';
import 'package:game_store/screens/detail_screen.dart';
import 'package:page_transition/page_transition.dart';

import '../constants/colors.dart';
import '../utils/screen_size.dart';

class DetailCard extends StatelessWidget {
  const DetailCard({super.key, required this.game});
  final Game game;

  @override
  Widget build(BuildContext context) {
    return Container(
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
                        image: DecorationImage(image: AssetImage(game.pic2), fit: BoxFit.cover)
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
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10
                          ),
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
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(2),
                                      height: 30,
                                      width: 30,
                                      child: SvgPicture.asset("assets/icons/apple.svg", color: whiteColor,),
                                    ),
                                    Text("App Store", style: TextStyle(color: whiteColor.withOpacity(0.4)),)
                                  ],
                                ),
                                Container(
                                  height: 40,
                                  width: 2,
                                  color: whiteColor. withOpacity(0.3),
                                ),
                                Column(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(2),
                                      height: 30,
                                      width: 30,
                                      child: SvgPicture.asset("assets/icons/logo.svg", color: whiteColor,),
                                    ),
                                    Text("Google Play", style: TextStyle(color: whiteColor.withOpacity(0.4)),)
                                  ],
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
    );
  }
}
