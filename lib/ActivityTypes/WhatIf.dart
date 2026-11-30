import 'package:app/AgeSelection.dart';
import 'package:flutter/material.dart';
import 'package:app/AuWidgets/CommonWidgets.dart';

class WhatIf extends StatelessWidget {
  const WhatIf(AgeGroup age, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 251, 104, 104),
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
              const SizedBox(height: 50),
              const AppBarAu(text: "Что делать если?", size: 30),
              const SizedBox(height: 20),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: const [
                    Center(child: Text("text", style: TextStyle(fontSize: 20, color: Colors.white))),
                    SizedBox(height: 20),
                    Center(child: Text("text", style: TextStyle(fontSize: 20, color: Colors.white))),
                    SizedBox(height: 20),
                    Center(child: Text("text", style: TextStyle(fontSize: 20, color: Colors.white))),
                  ],
                ),
              ),
            ],
          ),
          const BackArrow(),
        ],
      ),
    );
  }
}