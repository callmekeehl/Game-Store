import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:game_store/constants/colors.dart';
import 'package:game_store/models/game_model.dart';
import 'package:game_store/utils/screen_size.dart';
import 'package:game_store/widgets/bottom_bar.dart';
import 'package:game_store/widgets/game_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  void selectCat(index){
    setState(() {
      selectedIndex = index;
    });
  }

  // Category Widget
  Widget buildCat(String label, int index){
    return GestureDetector(
      onTap: (){
        selectCat(index);
      },
      child: Container(
          margin: EdgeInsets.only(right: 10),
          padding: EdgeInsets.symmetric(
              horizontal: 15
          ),
          height: AppMedia.height(context) * 0.04,
          decoration: BoxDecoration(
              color: selectedIndex == index? pinkColor : catColor,
              borderRadius: BorderRadius.circular(50)
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              selectedIndex == index?Container(
                height: 15,
                width: 15,
                decoration: BoxDecoration(
                    color: whiteColor,
                    shape: BoxShape.circle
                ),
              ) : Container(),
              SizedBox(width: 5,),
              Text(label, style: TextStyle(color: whiteColor, fontSize: 19),)
            ],
          )
      ),
    );
  }


  @override
  Widget build(BuildContext context) {

    PageController pageController = PageController();
    // Cat list
    List<Widget> catList = [
      buildCat("Popular", 0),
      buildCat("Newest", 1),
      buildCat("Recommended", 2),

    ];

    // Game List
    List<Game> gmList = [
      Game(
          "Fortnite",
          "Action Shooter",
          "assets/images/ft1.png",
          "assets/images/ft2.png",
          "assets/images/ft3.png",
          "assets/images/ft4.png",
          28,
          "Fortnite est un jeu vidéo en ligne développé par Epic Games, mondialement célèbre pour son mode de jeu gratuit Battle Royale, où jusqu'à 100 joueurs s'affrontent sur une île jusqu'à ce qu'il ne reste qu'un seul survivant ou une seule équipe.",
          [purpleColor, pinkColor]
      ),
      Game(
          "Roblox",
          "Sandbox",
          "assets/images/rbx1.png",
          "assets/images/rbx2.png",
          "assets/images/rbx3.png",
          "assets/images/rbx4.png",
          100,
          "Roblox n'est pas un jeu unique, mais une immense plateforme de création et de jeu en ligne qui héberge des millions d'« expériences » (jeux) immersives créées par sa communauté d'utilisateurs et de développeurs.",
          [blackColor ,darkCyan, cyanColor]
      ),
      Game(
          "COD",
          "FP Shooter",
          "assets/images/cod1.png",
          "assets/images/cod2.png",
          "assets/images/cod3.png",
          "assets/images/cod4.png",
          45,
          "Call of Duty: Warzone est un jeu de tir à la première personne (FPS) en ligne, jouable gratuitement (free-to-play), qui se concentre sur le mode Battle Royale à grande échelle (jusqu'à 150 joueurs). Le jeu plonge les participants dans des combats intenses sur d'immenses cartes,",
          [blackColor, darkGreen, greenColor]
      )
    ];

    // Game card list
    List<GameCard> gmCardList = [
      GameCard(game: gmList[0]),
      GameCard(game: gmList[1]),
      GameCard(game: gmList[2]),
    ];
    return Scaffold(
      extendBody: true,
      backgroundColor: darkBlue,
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
                purpleColor,
                darkBlue,
                blackColor
              ]
          )
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 12
                ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppBar(
                    backgroundColor: Colors.transparent,
                    leading: Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(image: AssetImage("assets/images/profile.jpeg"), fit: BoxFit.cover)
                      ),
                    ),
                    title: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Happy Wonderful", style: TextStyle(color: whiteColor.withOpacity(0.5), fontSize: 15),),
                            // Username
                            Text("Hi, Vitaly", style: TextStyle(color: whiteColor, fontSize: 20, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ],
                    ),
                    actions: [
                      Container(
                        padding: EdgeInsets.all(10),
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: whiteColor.withOpacity(0.15),
                          )
                        ),
                        child: SvgPicture.asset("assets/icons/menu.svg", color: whiteColor,),
                      )
                    ],
                  ),
                  SizedBox(height: AppMedia.height(context) * 0.04,),
                  Text("Let's Eguma", style: TextStyle(color: whiteColor.withOpacity(0.5), fontSize: 16),),
                  // HEADER
                  Text("Best Games", style: TextStyle(color: whiteColor, fontSize: 45, fontWeight: FontWeight.bold),),

                  SizedBox(height: AppMedia.height(context) * 0.02,),
                  // Cat list and search button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        height: AppMedia.height(context) * 0.04,
                        width: AppMedia.width(context) * 0.8,
                        child: ListView.builder(
                            itemCount: catList.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index){
                              return catList[index];
                            }
                        ),
                      ),
                      // Search button
                      Container(
                        padding: EdgeInsets.all(6),
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: catColor,
                          shape: BoxShape.circle
                        ),
                        child: SvgPicture.asset("assets/icons/search.svg", color: whiteColor,),
                      )
                    ],
                  )
                ],
              ),
            ),
            SizedBox(height: AppMedia.height(context) * 0.05,),
            // Game View
            Center(
              child: SizedBox(
                height: AppMedia.height(context) * 0.5,
                width: AppMedia.width(context),
                child: PageView.builder(
                  controller: pageController,
                  itemCount: gmCardList.length,
                    itemBuilder: (context, index){
                      return gmCardList[index];
                    }
                ),
              )
            ),
            Expanded(child: Container()),

          ],
        ),
      ),
      bottomNavigationBar: BottomBar(),
    );
  }
}
