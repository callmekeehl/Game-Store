import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../constants/colors.dart';
import '../utils/screen_size.dart';

class BottomBar extends StatelessWidget {
  const BottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
        borderRadius: BorderRadius.circular(50),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaY: 10,
            sigmaX: 10
          ),
          child: Container(
            padding: EdgeInsets.symmetric(
                horizontal: 20
            ),
            height: AppMedia.height(context) * 0.1,
            width: AppMedia.width(context),
            decoration: BoxDecoration(
              color: blackColor.withOpacity(0.6),
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40)
              ),
            ),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Container(
                    height: 45,
                    width: AppMedia.width(context) * 0.3,
                    decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.grey.withOpacity(0.4),
                        ),
                        borderRadius: BorderRadius.circular(50)
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(50),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaY: 10),
                            child: Container(
                              padding: EdgeInsets.all(6),
                              height: 45,
                              width: 45,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: pinkColor
                              ),
                              child: SvgPicture.asset("assets/icons/controller.svg", color: whiteColor,),
                            ),
                          ),
                        ),
                        SizedBox(width: 10,),
                        Text("Games", style: TextStyle(color: whiteColor),)
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(2),
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: whiteColor.withOpacity(0.5)
                            )
                        ),
                        child: SvgPicture.asset("assets/icons/favorite.svg", color: whiteColor,),
                      ),
                      SizedBox(width: 15,),
                      Container(
                        padding: EdgeInsets.all(2),
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: whiteColor.withOpacity(0.5)
                            )
                        ),
                        child: SvgPicture.asset("assets/icons/profile.svg", color: whiteColor,),
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      );
  }
}
