import 'package:app/AgeSelection.dart';
import 'package:flutter/material.dart';
import 'package:app/AuWidgets/CommonWidgets.dart';
import 'package:app/AuWidgets/ExpandableCard.dart';

class VestSyst extends StatelessWidget {
  final AgeGroup age;

  const VestSyst(this.age, {super.key});

  @override
  Widget build(BuildContext context) {
    switch (age) {
      case AgeGroup.$0to2:
        return const VestSyst0to2();

      case AgeGroup.$2to4:
        return const VestSyst2to4();

      case AgeGroup.$4to6:
        return const VestSyst4to6();

      case AgeGroup.$6to8:
        return const VestSyst6to8();
    }
  }
}


 
 
 

class VestSyst0to2 extends StatelessWidget {
  const VestSyst0to2({super.key});

  @override
  Widget build(BuildContext context) {
    return const _VestSystPage(
      children: [
        ExpandableCard(
          title: "Коляска",
          subtitle: "Подвески, мобили и дуга",
          icon: Icons.stroller_outlined,
          text:
              "Используем коляску и визуальные игрушки:\n\n"
              "• подвески\n"
              "• мобили\n"
              "• дугу\n\n"
              "Для ребёнка примерно от 1,5 лет "
              "можно использовать подходящие игрушки "
              "на дуге.",
        ),

        SizedBox(height: 16),

        ExpandableCard(
          title: "Качели",
          subtitle: "Раскачивание и игра",
          icon: Icons.swap_vert,
          text:
              "Используйте качели для раскачивания ребёнка.\n\n"
              "Во время игры можно:\n"
              "• бросать мяч\n"
              "• снимать наклейки с колен\n"
              "• играть в «Поймаю!»\n"
              "• играть в «Забодаю!»",
        ),

        SizedBox(height: 16),

        ExpandableCard(
          title: "Неровные поверхности",
          subtitle: "Движение с одеялом",
          icon: Icons.landscape_outlined,
          text:
              "Катайте малыша с помощью поднятия одеяла, "
              "создавая движение по неровной поверхности.",
        ),

        SizedBox(height: 16),

        ExpandableCard(
          title: "Раскачивание за руки",
          subtitle: "Движение вместе со взрослым",
          icon: Icons.pan_tool_outlined,
          text:
              "Раскачивайте ребёнка, держа его за руки.\n\n"
              "Если он не возражает, можно использовать "
              "также другие безопасные варианты движения.",
        ),

        SizedBox(height: 16),

        ExpandableCard(
          title: "Фитбол",
          subtitle: "Качаемся на большом мяче",
          icon: Icons.circle_outlined,
          text:
              "Качайте ребёнка на фитболе.",
        ),

        SizedBox(height: 16),

        ExpandableCard(
          title: "Ступени вместо лифта",
          subtitle: "Больше движения",
          icon: Icons.stairs_outlined,
          text:
              "Используем ступени вместо лифтов.\n\n"
              "Здесь можно добавить иллюстрацию "
              "с примером упражнения.",
        ),

        SizedBox(height: 16),

        ExpandableCard(
          title: "Бортики и камни",
          subtitle: "Ходим по неровным поверхностям",
          icon: Icons.directions_walk_outlined,
          text:
              "Ходим по бордюрам, держась за руку взрослого.\n\n"
              "Также можно ходить по камням и другим "
              "подходящим неровным поверхностям.",
        ),

        SizedBox(height: 24),

        _Disclaimer(
          text:
              "Чем больше баланса, тем лучше идёт развитие.",
        ),

        SizedBox(height: 20),
      ],
    );
  }
}


 
 
 

class VestSyst2to4 extends StatelessWidget {
  const VestSyst2to4({super.key});

  @override
  Widget build(BuildContext context) {
    return const _VestSystPage(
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


 
 
 

class VestSyst4to6 extends StatelessWidget {
  const VestSyst4to6({super.key});

  @override
  Widget build(BuildContext context) {
    return const _VestSystPage(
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
          subtitle: "Двигаемся вместе",
          icon: Icons.directions_run,
          text:
              "Двигайтесь за ребёнком и постепенно "
              "приближайтесь к нему.\n\n"
              "Скажите: «Сейчас догоню!» и продолжайте игру.",
        ),
      ],
    );
  }
}


 
 
 

class VestSyst6to8 extends StatelessWidget {
  const VestSyst6to8({super.key});

  @override
  Widget build(BuildContext context) {
    return const _VestSystPage(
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
          subtitle: "Двигаемся вместе",
          icon: Icons.directions_run,
          text:
              "Двигайтесь за ребёнком и постепенно "
              "приближайтесь к нему.\n\n"
              "Скажите: «Сейчас догоню!» и продолжайте игру.",
        ),

        SizedBox(height: 16),

        ExpandableCard(
          title: "«Где пальчик? Где ножка?»",
          subtitle: "Находим части тела",
          icon: Icons.accessibility_new,
          text:
              "Взрослый спрашивает и помогает ребёнку "
              "находить разные части тела.",
        ),
      ],
    );
  }
}


 
 
 

class _VestSystPage extends StatelessWidget {
  final List<Widget> children;

  const _VestSystPage({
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
                  text: "Вестибулярная система",
                  size: 27,
                ),

                const SizedBox(height: 12),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    "Движение, раскачивание и "
                    "развитие чувства баланса",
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