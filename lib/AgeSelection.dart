import 'package:app/ActivityTypes/WhatIf.dart';
import 'package:app/ActivityTypes/LetsPlay.dart';
import 'package:app/ActivityTypes/KeepCalm/KeepCalmTypes.dart';
import 'package:app/ActivityTypes/Together.dart';
import 'package:app/ActivityTypes/HandleIt.dart';
import 'package:flutter/material.dart';
import 'package:app/ActivityTypes/DavaiPogovorim.dart';
import 'package:app/AuWidgets/CommonWidgets.dart';

enum ActivityType {
  letsTalk,
  cantHandle,
  together,
  letsPlay,
  calmDown,
  whatToDo
}

enum AgeGroup {
  $0to2,
  $2to4,
  $4to6,
  $6to8
}


class AgeSelection extends StatelessWidget {
  final ActivityType activityType;

  const AgeSelection({required this.activityType, super.key});

  void goToNextPage (BuildContext context, AgeGroup age) {
    Widget nextPage;

    switch(activityType) {
      case ActivityType.letsTalk:
        nextPage = DavaiPogovorim(age);
        break;
      
      case ActivityType.cantHandle:
        nextPage = HandleIt(age);
        break;
      
      case ActivityType.together:
        nextPage = Together(age);
        break;

      case ActivityType.letsPlay:
        nextPage = LetsPlay(age);
        break;
      
      case ActivityType.calmDown:
        nextPage = KeepCalmTypes(age);
        break;
      
      case ActivityType.whatToDo:
        nextPage = WhatIf(age);
        break;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => nextPage,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
          child: Image.asset(
            'assets/images/background.png',
            fit: BoxFit.cover,
          ),
        ),
          Column(
          children: [
            SizedBox(height: 50),
            AppBarAu(
              text: "Выберите возраст",
              size: 30
            ),

            SizedBox(height: 10),

            Expanded(
              child: ListView(
                padding: EdgeInsets.all(0),
                children: [
                  ActivityTypeCardRow(
                    leftChild: ActivityTypeCard(
                        name: "assets/images/Ages/age0to2.png",
                        onTap: () {
                          goToNextPage(context, AgeGroup.$0to2);
                          },
                      ), 
                    rightChild: ActivityTypeCard(
                        name: "assets/images/Ages/age2to4.png",
                        onTap: () {
                          goToNextPage(context, AgeGroup.$2to4);
                          },
                        ),
                  ),


                  SizedBox(height: 20),


                  ActivityTypeCardRow(
                    leftChild: ActivityTypeCard(
                        name: "assets/images/Ages/age4to6.png",
                        onTap: () {
                          goToNextPage(context, AgeGroup.$4to6);
                          },
                        ), 
                    rightChild: ActivityTypeCard(
                        name: "assets/images/Ages/age6to8.png",
                        onTap: () {
                          goToNextPage(context, AgeGroup.$6to8);
                          },
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const BackArrow(),
      ])
    );
  }
}