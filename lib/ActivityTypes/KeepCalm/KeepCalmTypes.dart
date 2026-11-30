import 'package:app/ActivityTypes/KeepCalm/KeepCalm.dart';
import 'package:flutter/material.dart';
import 'package:app/AgeSelection.dart';
import 'package:app/AuWidgets/CommonWidgets.dart';

enum KeepCalmType {
  VestSyst,
  ProPrio,
  Tactile,
}


class KeepCalmTypes extends StatelessWidget {
  final AgeGroup age;

  const KeepCalmTypes(this.age, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 104, 202, 251),
      body: Stack(
        children: [
          Positioned.fill(
          child: Image.asset(
            'assets/images/background.png',
            fit: BoxFit.fill,
          ),
        ),
          Column(
          children: [
            SizedBox(height: 50),
            AppBarAu(
              text: "Выберите ...",
              size: 30
            ),

            SizedBox(height: 10),

            Expanded(
              child: ListView(
                padding: EdgeInsets.all(0),
                children: [
                  ActivityTypeCardRow(
                  leftChild: ActivityTypeCard1(
                    name: "assets/images/Activities/KeepCalm/Tactile.png",
                    onTap: () {
                      Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => KeepCalm(KeepCalmType.Tactile, age),
                            ),
                          );
                    },
                  ),
                  rightChild: ActivityTypeCard1(
                    name: "assets/images/Activities/KeepCalm/VestSyst.png",
                    onTap: () {
                      Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => KeepCalm(KeepCalmType.VestSyst, age),
                            ),
                          );
                    },
                  ),
                ),

                  SizedBox(height: 20),

                  Center(child: ActivityTypeCard1(
                        name: "assets/images/Activities/KeepCalm/ProPrio.png",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => KeepCalm(KeepCalmType.ProPrio, age),
                            ),
                          );
                        },
                      )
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