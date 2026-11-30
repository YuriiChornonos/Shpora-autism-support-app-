import 'package:app/AgeSelection.dart';
import 'package:flutter/material.dart';
import 'package:app/AuWidgets/CommonWidgets.dart';

class DavaiPogovorim extends StatefulWidget {
  final AgeGroup age;

  const DavaiPogovorim(this.age, {super.key});

  @override
  State<DavaiPogovorim> createState() => _DavaiPogovorimState();
}

class _DavaiPogovorimState extends State<DavaiPogovorim> {
  int currentPage = 0;

  final List<Color> pageColors = [
    const Color.fromARGB(255, 255, 254, 255),
    const Color.fromARGB(255, 247, 224, 156),
    const Color(0xFFD8CDED),
    const Color(0xFFF0CDD6),
    const Color(0xFFCAE1D1),
    const Color(0xFFB8D5E8),
  ];

  @override
  Widget build(BuildContext context) {
    Widget content;
    String title;

    switch (widget.age) {
      case AgeGroup.$0to2:
        content = DP0to2(
          onPageChanged: (index) {
            setState(() {
              currentPage = index;
            });
          },
        );
        title = "Давай поговорим?\n0-2";
        break;

      case AgeGroup.$2to4:
        content = DP2to4();
        title = "Давай поговорим?\n2-4";
        break;

      case AgeGroup.$4to6:
        content = DP4to6();
        title = "Давай поговорим?\n4-6";
        break;

      case AgeGroup.$6to8:
        content = DP6to8();
        title = "Давай поговорим?\n6-8";
        break;
    }

    return Scaffold(
      backgroundColor: pageColors[currentPage],

      body: Stack(
        children: [
          Column(
            children: [
              const SizedBox(height: 50),

              AppBarAu(
                text: title,
                size: 30,
              ),

              const SizedBox(height: 20),

              content,
            ],
          ),

          const BackArrow(),
        ],
      ),
    );
  }
}


class DP0to2 extends StatelessWidget {
  final Function(int) onPageChanged;

  const DP0to2({
    super.key,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: PageView(
        onPageChanged: onPageChanged,

        children: [
          Text(
            "Описание раздела",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),

          Column(
            children: [
                ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image.asset("assets/images/Activities/DavaiPogovorim/identicalToys.png",
                  height: 400,
                  width: 400
                ),
              ),
                SizedBox(height: 10),
                Padding(
                padding: EdgeInsets.all(20),
                child: Text("Возьмите два набора одинаковых игрушек: кубики, мячи, музыкальные "
                "инструменты, машинки, куклы, материал для творчества, фигурки животных",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                      ),
                    ),
                )
                ]
          ),

          Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image.asset("assets/images/Activities/DavaiPogovorim/mirroring.png",
                  height: 400,
                  width: 400
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.all(20),
                child: Text("Сядьте на пол вместе с ребёнком на один уровень, имитируйте все движения, шаги, позу и голос ребёнка",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                  ),
                ),
              )
            ],
          ),

          Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image.asset("assets/images/Activities/DavaiPogovorim/emotions.png",
                  height: 400,
                  width: 400
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.all(20),
                child: Text("Преувеличиваете свои эмоции, восторгайтесь и используйте звуковые эффекты",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                  ),
                ),
              )
            ],
          ),

          Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image.asset("assets/images/Activities/DavaiPogovorim/redirecting.png",
                  height: 400,
                  width: 400
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.all(20),
                child: Text("Меняйте вид деятельности, который чрезмерно увлекает ребёнка и уводит от взаимодействия",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                  ),
                ),
              )
            ],
          ),

          Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image.asset("assets/images/Activities/DavaiPogovorim/simpleSpeech.png",
                  height: 400,
                  width: 400
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.all(20),
                child: Text("Говорите просто, медленно повторяйте важные слова.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                  ),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}

class DP2to4 extends StatelessWidget {
  const DP2to4({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: PageView(
        children: const [
          Text(
            "Описание раздела",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            )
          ),
          Text(
            "Описание раздела",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            )
          ),
          Text(
            "Описание раздела",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            )
          ),
          Text(
            "Описание раздела",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            )
          ),
          Text(
            "Описание раздела",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            )
          ),
        ],
      ),
    );
  }
}

class DP4to6 extends StatelessWidget {
  const DP4to6({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: PageView(
        children: const [
          Text(
            "Описание раздела",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            )
          ),
          Text(
            "Описание раздела",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            )
          ),
          Text(
            "Описание раздела",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            )
          ),
          Text(
            "Описание раздела",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            )
          ),
          Text(
            "Описание раздела",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            )
          ),
        ],
      ),
    );
  }
}

class DP6to8 extends StatelessWidget {
  const DP6to8({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: PageView(
        children: const [
          Text(
            "Описание раздела",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            )
          ),
          Text(
            "Описание раздела",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            )
          ),
          Text(
            "Описание раздела",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            )
          ),
          Text(
            "Описание раздела",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            )
          ),
          Text(
            "Описание раздела",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            )
          ),
        ],
      ),
    );
  }
}
