import 'package:app/AgeSelection.dart';
import 'package:flutter/material.dart';
import 'package:app/AuWidgets/CommonWidgets.dart';
import 'package:app/AuWidgets/ExpandableCard.dart';

class Tactile extends StatelessWidget {
  final AgeGroup age;

  const Tactile(this.age, {super.key});

  @override
  Widget build(BuildContext context) {
    switch (age) {
      case AgeGroup.$0to2:
        return const Tactile0to2();

      case AgeGroup.$2to4:
        return const Tactile2to4();

      case AgeGroup.$4to6:
        return const Tactile4to6();

      case AgeGroup.$6to8:
        return const Tactile6to8();
    }
  }
}


 
 
 

class Tactile0to2 extends StatelessWidget {
  const Tactile0to2({super.key});

  @override
  Widget build(BuildContext context) {
    return const _TactilePage(
      children: [
        ExpandableCard(
          title: "Чешем ребёнка щёткой",
          subtitle: "Мягкие прикосновения",
          icon: Icons.brush_outlined,
          text:
              "Чем чаще, тем лучше!\n\n"
              "1. Прикосните щётку к рукам, ногам, спине.\n\n"
              "2. Водите щёткой по рукам, ногам, спине.\n\n"
              "3. Щиплем легко и приятно в тех местах, "
              "где была щётка.",
        ),

        SizedBox(height: 16),

        ExpandableCard(
          title: "Различные текстуры",
          subtitle: "Прикасаемся к разным материалам",
          icon: Icons.touch_app_outlined,
          text:
              "Прикасаем к телу ребёнка различные текстуры.",
        ),

        SizedBox(height: 16),

        ExpandableCard(
          title: "Игры с различными материалами",
          subtitle: "Коробка или мини-бассейн",
          icon: Icons.inventory_2_outlined,
          text:
              "Даем играть с различными материалами "
              "в большой коробке или мини-бассейне.\n\n"
              "Можно использовать:\n"
              "• крупы\n"
              "• гидрогелевые шарики\n"
              "• песок\n"
              "• мелкие камни\n\n"
              "!!! Не оставляйте малыша во время этой игры, "
              "чтобы он ничего не съел.",
        ),

        SizedBox(height: 16),

        ExpandableCard(
          title: "«Грязь» в мини-бассейне",
          subtitle: "Краски, крупы и вода",
          icon: Icons.water_drop_outlined,
          text:
              "Устраиваем в мини-бассейне «грязь», "
              "смешивая детские краски с крупами или водой.\n\n"
              "Чем больше последней игры, тем лучше ребенок "
              "подготовится к горшку.",
        ),

        SizedBox(height: 16),

        ExpandableCard(
          title: "Замороженное фруктовое пюре",
          subtitle: "После еды или во время перекуса",
          icon: Icons.ac_unit_outlined,
          text:
              "Заморозьте фруктовое пюре в формочки "
              "для мороженого и давайте ребёнку "
              "после еды или во время перекуса.",
        ),

        SizedBox(height: 16),

        ExpandableCard(
          title: "Сухари, крекеры и силиконовые грызуны",
          subtitle: "Различные ощущения во рту",
          icon: Icons.restaurant_outlined,
          text:
              "Используйте сухари, крекеры и силиконовые "
              "грызуны.",
        ),

        SizedBox(height: 16),

        ExpandableCard(
          title: "Вибро-щётки и вибро-игрушки",
          subtitle: "Вибрационные ощущения",
          icon: Icons.vibration,
          text:
              "Воздействуйте вибро-щётками и вибро-игрушками "
              "на зону речевого аппарата.",
        ),

        SizedBox(height: 24),

        _Disclaimer(
          icon: Icons.info_outline,
          text:
              "Тактильной интеграции должно быть столько — "
              "сколько необходимо малышу.",
        ),

        SizedBox(height: 12),

        _Disclaimer(
          icon: Icons.warning_amber_rounded,
          text:
              "Не оставляйте малыша во время этой игры, "
              "чтобы он ничего не съел.",
        ),

        SizedBox(height: 20),
      ],
    );
  }
}


 
 
 

class Tactile2to4 extends StatelessWidget {
  const Tactile2to4({super.key});

  @override
  Widget build(BuildContext context) {
    return const _TactilePage(
      children: [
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
      ],
    );
  }
}


 
 
 

class Tactile4to6 extends StatelessWidget {
  const Tactile4to6({super.key});

  @override
  Widget build(BuildContext context) {
    return const _TactilePage(
      children: [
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
              "Закройте игрушкой своё лицо, затем уберите её "
              "и скажите: «Ку-ку!»",
        ),
      ],
    );
  }
}


 
 
 

class Tactile6to8 extends StatelessWidget {
  const Tactile6to8({super.key});

  @override
  Widget build(BuildContext context) {
    return const _TactilePage(
      children: [
        ExpandableCard(
          title: "Чешем ребёнка щёткой",
          subtitle: "Мягкие прикосновения",
          icon: Icons.brush_outlined,
          text:
              "1. Прикосните щётку к рукам, ногам и спине.\n\n"
              "2. Повторите прикосновения в тех же местах.\n\n"
              "Важно, чтобы прикосновения были лёгкими "
              "и приятными для ребёнка.",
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


 
 
 

class _TactilePage extends StatelessWidget {
  final List<Widget> children;

  const _TactilePage({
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
                  text: "Тактильная система",
                  size: 28,
                ),

                const SizedBox(height: 12),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    "Игры и занятия с разными "
                    "прикосновениями и текстурами",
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
  final IconData icon;
  final String text;

  const _Disclaimer({
    required this.icon,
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
          Icon(
            icon,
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