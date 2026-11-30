import 'package:app/AgeSelection.dart';
import 'package:app/AuWidgets/CommonWidgets.dart';
import 'package:app/ActivityTypes/Sounds.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: 'MyFont',
      ),
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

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

           
          Positioned.fill(
            child: ListView(
              children: [
                Image.asset("assets/images/logo.png", width: 150, height: 130),
                ActivityTypeCardRow(
                  leftChild: ActivityTypeCard(
                    name: "assets/images/Activities/DavaiPogovorim.png",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AgeSelection(
                            activityType: ActivityType.letsTalk,
                          ),
                        ),
                      );
                    },
                  ),
                  rightChild: ActivityTypeCard(
                    name: "assets/images/Activities/HandleIt.png",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AgeSelection(
                            activityType: ActivityType.cantHandle,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 20),

                ActivityTypeCardRow(
                  leftChild: ActivityTypeCard(
                    name: "assets/images/Activities/Together.png",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AgeSelection(
                            activityType: ActivityType.together,
                          ),
                        ),
                      );
                    },
                  ),
                  rightChild: ActivityTypeCard(
                    name: "assets/images/Activities/LetsPlay.png",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AgeSelection(
                            activityType: ActivityType.letsPlay,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 20),

                ActivityTypeCardRow(
                  leftChild: ActivityTypeCard(
                    name: "assets/images/Activities/KeepCalm.png",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AgeSelection(
                            activityType: ActivityType.calmDown,
                          ),
                        ),
                      );
                    },
                  ),
                  rightChild: ActivityTypeCard(
                    name: "assets/images/Activities/WhatIf.png",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AgeSelection(
                            activityType: ActivityType.whatToDo,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 20),

                Center(
                  child: ActivityTypeCard(
                    name: "assets/images/Activities/Sounds.png",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Sounds(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
