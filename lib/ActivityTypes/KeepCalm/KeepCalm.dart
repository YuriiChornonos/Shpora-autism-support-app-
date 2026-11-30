import 'package:app/ActivityTypes/KeepCalm/KeepCalmTypes.dart';
import 'package:app/AgeSelection.dart';
import 'package:flutter/material.dart';
import 'package:app/ActivityTypes/KeepCalm/KeepCalmTypesF/VestSyst.dart';
import 'package:app/ActivityTypes/KeepCalm/KeepCalmTypesF/ProPrio.dart';
import 'package:app/ActivityTypes/KeepCalm/KeepCalmTypesF/Tactile.dart';


class KeepCalm extends StatelessWidget {
  final KeepCalmType keepCalmType;
  final AgeGroup age;

  const KeepCalm(this.keepCalmType, this.age, {super.key});

  @override
  Widget build(BuildContext context) {
    Widget content;
    switch (keepCalmType) {
      case KeepCalmType.VestSyst:
        content = VestSyst(age);
        break;
      case KeepCalmType.ProPrio:
        content = ProPrio(age);
        break;
      case KeepCalmType.Tactile: 
        content = Tactile(age);
        break;
    }

    return  content; 
  }
}