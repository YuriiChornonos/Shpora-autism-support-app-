import 'package:app/AgeSelection.dart';
import 'package:app/AuWidgets/ExpandableCard.dart';
import 'package:flutter/material.dart';
import 'package:app/AuWidgets/CommonWidgets.dart';

class Together extends StatelessWidget {
  const Together(AgeGroup age, {super.key});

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
            child: Container(
              color: Colors.white.withOpacity(0.15),
            ),
          ),

           
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 20),

                const AppBarAu(
                  text: "Давай вместе",
                  size: 30,
                ),

                const SizedBox(height: 12),

                 
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    "Простые игры для общения, внимания "
                    "и совместного взаимодействия",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      height: 1.3,
                      color: Colors.black87,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                 
                Expanded(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 30),
                    children: const [
                      ExpandableCard(
                        title: "«Глазки»",
                        subtitle: "Находим части лица",
                        icon: Icons.visibility_outlined,
                        text:
                            "Используйте наклейки, краски на лице "
                            "или любимую игрушку ребёнка.\n\n"
                            "Спросите: «Где у мамы глазки?»\n"
                            "Покажите глаза и скажите: «Вот!»\n\n"
                            "Затем попробуйте найти нос, рот и другие "
                            "части лица.",
                      ),

                      SizedBox(height: 16),

                      ExpandableCard(
                        title: "«Ку-ку»",
                        subtitle: "Игра в прятки",
                        icon: Icons.visibility_off_outlined,
                        text:
                            "Некоторым детям сложно удерживать внимание "
                            "на людях, поэтому вместо рук можно использовать "
                            "игрушки.\n\n"
                            "Закройте игрушкой своё лицо, а затем уберите её "
                            "и скажите: «Ку-ку!»",
                      ),

                      SizedBox(height: 16),

                      ExpandableCard(
                        title: "«Догоню»",
                        subtitle: "Двигаемся и играем вместе",
                        icon: Icons.directions_run,
                        text:
                            "Двигайтесь за ребёнком, создавая ощущение "
                            "весёлой игры и совместного движения.\n\n"
                            "Можно постепенно приближаться и говорить: "
                            "«Сейчас догоню!»",
                      ),

                      SizedBox(height: 16),

                      ExpandableCard(
                        title: "«Где пальчик? Где ножка?»",
                        subtitle: "Находим части тела",
                        icon: Icons.accessibility_new,
                        text:
                            "Взрослый спрашивает и помогает ребёнку "
                            "находить разные части тела.\n\n"
                            "Например: «Где пальчик?» — покажите пальчик. "
                            "Затем попробуйте: «Где ножка?», «Где носик?» "
                            "и другие части тела.",
                      ),

                      SizedBox(height: 16),

                      ExpandableCard(
                        title: "«Шарик»",
                        subtitle: "Ищем и возвращаем шарик",
                        icon: Icons.circle_outlined,
                        text:
                            "Взрослый надувает шарик и привлекает внимание: "
                            "«Смотри!»\n\n"
                            "Затем отпускает шарик. Ребёнку нужно найти "
                            "сдувшийся шарик и принести его взрослому, "
                            "чтобы повторить игру.",
                      ),

                      SizedBox(height: 100,)
                    ],
                  ),
                ),
              ],
            ),
          ),

           
          const BackArrow(),
        ],
      ),
    );
  }
}