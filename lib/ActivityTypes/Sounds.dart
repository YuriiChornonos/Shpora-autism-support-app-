import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:app/AuWidgets/CommonWidgets.dart';

class Sounds extends StatelessWidget {
  Sounds({super.key});

  final AudioPlayer player = AudioPlayer();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 104, 202, 251),
      body: Stack(
        children: [Column(
          children: [
            SizedBox(height: 100),
            Center(
            child:
              Card(
              elevation: 10,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(28)
              ),
              color: Color.fromARGB(255, 255, 240, 72),
              child: InkWell(
                borderRadius: BorderRadius.circular(28),
                onTap: () async {
                    await player.play(AssetSource('audio/Beyond_Limits.mp3'));
                  },
                child: Image.asset('assets/images/MusicalNote.png', width: 250, height: 250),
              )
              )
            )
          ]),
          const BackArrow(),
        ])
      );
    }              
  }
