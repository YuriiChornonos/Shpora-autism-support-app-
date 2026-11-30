import 'package:app/AgeSelection.dart';
import 'package:flutter/material.dart';
import 'package:app/AuWidgets/CommonWidgets.dart';
import 'package:app/AuWidgets/ExpandableCard.dart';

class ProPrio extends StatelessWidget {
  final AgeGroup age;

  const ProPrio(this.age, {super.key});

  @override
  Widget build(BuildContext context) {
    switch (age) {
      case AgeGroup.$0to2:
        return const ProPrio0to2();

      case AgeGroup.$2to4:
        return const ProPrio2to4();

      case AgeGroup.$4to6:
        return const ProPrio4to6();

      case AgeGroup.$6to8:
        return const ProPrio6to8();
    }
  }
}


 
 
 

class ProPrio0to2 extends StatelessWidget {
  const ProPrio0to2({super.key});

  @override
  Widget build(BuildContext context) {
    return const _ProPrioPage(
      children: [
        ExpandableCard(
          title: "Ползанье",
          subtitle: "На животе и на четвереньках",
          icon: Icons.child_care_outlined,
          text:
              "Предлагайте ребёнку ползать:\n\n"
              "• по полу\n"
              "• по ступенькам\n"
              "• по подушкам\n"
              "• по песку\n"
              "• по траве",
        ),

        SizedBox(height: 16),

        ExpandableCard(
          title: "Статичный массаж",
          subtitle: "Надавливание на тело",
          icon: Icons.pan_tool_outlined,
          text:
              "Массаж в виде статичного надавливания "
              "на ножки, ручки и спину.\n\n"
              "На выдох надавили, на вдох отпустили.",
        ),

        SizedBox(height: 16),

        ExpandableCard(
          title: "Тяжёлые игрушки",
          subtitle: "Носим и передвигаем",
          icon: Icons.inventory_2_outlined,
          text:
              "Используйте тяжёлые игрушки.\n\n"
              "Давайте ребёнку носить и передвигать "
              "подходящие для него тяжёлые вещи.\n\n"
              "Чем больше тяжести нужно малышу передвигать, "
              "поднимать и носить, тем больше обратной связи "
              "получает мозг.",
        ),

        SizedBox(height: 16),

        ExpandableCard(
          title: "Наклоняемся и поднимаем игрушки",
          subtitle: "Разнообразные движения",
          icon: Icons.keyboard_double_arrow_down_outlined,
          text:
              "Предлагайте ребёнку наклоняться и поднимать "
              "разнообразные игрушки.",
        ),

        SizedBox(height: 20),

        _Disclaimer(
          text:
              "Подбирайте предметы с учётом возможностей "
              "и безопасности ребёнка.",
        ),
      ],
    );
  }
}


 
 
 

class ProPrio2to4 extends StatelessWidget {
  const ProPrio2to4({super.key});

  @override
  Widget build(BuildContext context) {
    return const _ProPrioPage(
      children: [
        ExpandableCard(
          title: "«Глазки»",
          subtitle: "Находим части лица",
          icon: Icons.visibility_outlined,
          text:
              "Используйте наклейки, краски на лице "
              "или любимую игрушку ребёнка.\n\n"
              "Спросите: «Где у мамы глазки?»\n"
              "Покажите глаза и скажите: «Вот!»",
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
              "Закройте игрушкой своё лицо, затем уберите её "
              "и скажите: «Ку-ку!»",
        ),
      ],
    );
  }
}


 
 
 

class ProPrio4to6 extends StatelessWidget {
  const ProPrio4to6({super.key});

  @override
  Widget build(BuildContext context) {
    return const _ProPrioPage(
      children: [
        ExpandableCard(
          title: "«Глазки»",
          subtitle: "Находим части лица",
          icon: Icons.visibility_outlined,
          text:
              "Используйте наклейки, краски на лице "
              "или любимую игрушку ребёнка.\n\n"
              "Спросите: «Где у мамы глазки?»\n"
              "Покажите глаза и скажите: «Вот!»",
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
              "Закройте игрушкой своё лицо, затем уберите её "
              "и скажите: «Ку-ку!»",
        ),

        SizedBox(height: 16),

        ExpandableCard(
          title: "«Догоню»",
          subtitle: "Двигаемся и играем вместе",
          icon: Icons.directions_run,
          text:
              "Двигайтесь за ребёнком, создавая ощущение "
              "весёлой совместной игры.\n\n"
              "Можно постепенно приближаться и говорить: "
              "«Сейчас догоню!»",
        ),
      ],
    );
  }
}


 
 
 

class ProPrio6to8 extends StatelessWidget {
  const ProPrio6to8({super.key});

  @override
  Widget build(BuildContext context) {
    return const _ProPrioPage(
      children: [
        ExpandableCard(
          title: "«Глазки»",
          subtitle: "Находим части лица",
          icon: Icons.visibility_outlined,
          text:
              "Используйте наклейки, краски на лице "
              "или любимую игрушку ребёнка.\n\n"
              "Спросите: «Где у мамы глазки?»\n"
              "Покажите глаза и скажите: «Вот!»",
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
              "Закройте игрушкой своё лицо, затем уберите её "
              "и скажите: «Ку-ку!»",
        ),

        SizedBox(height: 16),

        ExpandableCard(
          title: "«Догоню»",
          subtitle: "Двигаемся и играем вместе",
          icon: Icons.directions_run,
          text:
              "Двигайтесь за ребёнком, создавая ощущение "
              "весёлой совместной игры.\n\n"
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
              "Например: «Где пальчик?», «Где ножка?», "
              "«Где носик?»",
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
              "его и принести взрослому, чтобы повторить игру.",
        ),
      ],
    );
  }
}


 
 
 

class _ProPrioPage extends StatelessWidget {
  final List<Widget> children;

  const _ProPrioPage({
    required this.children,
  });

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
                  text: "Проприоцепция",
                  size: 29,
                ),

                const SizedBox(height: 8),

                const Text(
                  "Мышечное чувство",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 12),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    "Движения, нагрузка и ощущение "
                    "положения тела",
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
                    padding: const EdgeInsets.fromLTRB(
                      16,
                      0,
                      16,
                      30,
                    ),
                    children: children,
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


 
 
 

class _Disclaimer extends StatelessWidget {
  final String text;

  const _Disclaimer({
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.88),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.info_outline,
            size: 24,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 15,
                height: 1.4,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}