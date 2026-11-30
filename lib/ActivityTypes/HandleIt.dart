import 'package:app/AgeSelection.dart';
import 'package:flutter/material.dart';
import 'package:app/AuWidgets/CommonWidgets.dart';

class HandleIt extends StatefulWidget {
  final AgeGroup age;

  const HandleIt(this.age, {super.key});

  @override
  State<HandleIt> createState() => _HandleItState();
}

class _HandleItState extends State<HandleIt> {
  int currentPage = 0;
  List<int> tapCounts = [0, 0, 0, 0, 0];


  Widget buildTapHint() {
    int requiredTaps;

    switch (currentPage) {
      case 0:
        requiredTaps = 4;
        break;
      case 1:
        requiredTaps = 1;
        break;
      case 2:
        requiredTaps = 1;
        break;
      case 3:
        requiredTaps = 1;
        break;
      default:
        requiredTaps = 1;
    }

    bool isFinished = tapCounts[currentPage] >= requiredTaps;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 300),
      opacity: isFinished ? 0 : 1,
      child: const Column(
        children: [
          Text(
            "Нажмите, чтобы продолжить",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }



  Widget buildPageIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        4,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: currentPage == index ? 22 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: currentPage == index
                ? const Color.fromARGB(255, 142, 100, 255)
                : Colors.black26,
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          tapCounts[currentPage]++;
        });
      },
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 214, 161, 223),
        body: Stack(
          children: [

            Column(
              children: [
                const SizedBox(height: 40),

                AppBarAu(
                  text: "",
                  size: 0,
                ),

                Expanded(
                  child: PageView(
                    onPageChanged: (page) {
                      setState(() {
                        currentPage = page;
                      });
                    },

                    children: [
                       
                       
                       
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40),
                        child: Column(
                          children: [
                            const SizedBox(height: 200),

                            AnimatedOpacity(
                              duration: const Duration(seconds: 1),
                              opacity: tapCounts[0] >= 1 ? 1 : 0,
                              child: const Text(
                                "Если вы думаете, что что-то идёт не так,",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            AnimatedOpacity(
                              duration: const Duration(seconds: 1),
                              opacity: tapCounts[0] >= 2 ? 1 : 0,
                              child: const Text(
                                "то что-то идёт не так.",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            const SizedBox(height: 40),

                            AnimatedOpacity(
                              duration: const Duration(seconds: 1),
                              opacity: tapCounts[0] >= 3 ? 1 : 0,
                              child: const Text(
                                "Мама - лучший анализатор!",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            const SizedBox(height: 40),

                            AnimatedOpacity(
                              duration: const Duration(seconds: 1),
                              opacity: tapCounts[0] >= 4 ? 1 : 0,
                              child: const Text(
                                "Доверяйте себе!",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                       
                       
                       
                      AnimatedOpacity(
                        duration: const Duration(seconds: 1),
                        opacity: tapCounts[1] >= 1 ? 1 : 0,
                        child: Stack(
                          children: [
                            Positioned(
                              top: 65,
                              child: Container(
                                width: 440,
                                height: 395,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: const Color.fromARGB(255, 173, 147, 247),
                                    width: 3,
                                  ),
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(30),
                                    topRight: Radius.circular(30),
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(28),
                                    topRight: Radius.circular(28),
                                  ),
                                  child: Image.asset(
                                    "assets/images/Activities/HandleIt/Son.png",
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: 15,
                              left: 167,
                              child: AnimatedOpacity(
                                duration: const Duration(seconds: 1),
                                opacity: tapCounts[1] >= 1 ? 1 : 0,
                                child: const Text(
                                  "Первое:",
                                  style: TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                            ),

                            Positioned(
                              top: 440,
                              child: Container(
                                height: 500,
                                width: 440,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(255, 214, 161, 223),
                                  border: Border.all(
                                    color: const Color.fromARGB(255, 173, 147, 247),
                                    width: 3,
                                  ),
                                  borderRadius: BorderRadius.circular(28),
                                ),
                                child: const Padding(
                                  padding: EdgeInsets.all(40),
                                  child: Text(
                                    "Настройте предсказуемый режима дня:\n"
                                    "строгий режим для сна и пробуждения.\n"
                                    "(дадите выспаться, не сможете уложить "
                                    "на следующий сон)",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 23,
                                      fontWeight: FontWeight.w600,
                                      height: 1.6,
                                    ),
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),

                       
                       
                       
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 25),
                        child: Column(
                          children: [
                            const SizedBox(height: 20),

                            AnimatedOpacity(
                              duration: const Duration(seconds: 1),
                              opacity: tapCounts[2] >= 1 ? 1 : 0,
                              child: const Text(
                                "Второе:",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),

                            const SizedBox(height: 15),

                            AnimatedOpacity(
                              duration: const Duration(seconds: 1),
                              opacity: tapCounts[2] >= 1 ? 1 : 0,
                              child: Column(
                                children: [
                                  SizedBox(
                                    width: 400,
                                    height: 360,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(30),
                                      child: Image.asset(
                                        "assets/images/Activities/HandleIt/Eda.png",
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 20),

                                  const Divider(
                                    color: Colors.black,
                                  ),

                                  const SizedBox(height: 10),

                                  const Text(
                                    "Пунктуальность питания – снижает "
                                    "сенсорную перегрузку, способствует меньшему "
                                    "количеству перепадов настроения и большему "
                                    "чувству безопасности и контроля\n"
                                    "(уменьшите потребление глютена, казеина, "
                                    "сахара - или отмените)",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 23,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            AnimatedOpacity(
                              duration: const Duration(seconds: 1),
                              opacity: tapCounts[2] >= 1 ? 1 : 0,
                              child: Column(
                                children: [
                                  const Text(
                                    "До трёх лет данная диета способствует "
                                    "улучшению речевых возможностей для детей с РАС\n",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 23,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),

                                  const SizedBox(height: 5),

                                  Text(
                                    "Научные исследования →",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      decoration: TextDecoration.underline,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                       
                       
                       
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 25),
                        child: AnimatedOpacity(
                          duration: const Duration(seconds: 1),
                          opacity: tapCounts[3] >= 1 ? 1 : 0,
                          child: ListView(
                            children: [
                              const Text(
                                "Третье:",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),

                              const SizedBox(height: 20),

                              const Text(
                                "Вводим понятие «сейчас – потом», "
                                "меньше перепадов настроения, больше "
                                "безопасности и контроля",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 23,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),

                              const SizedBox(height: 10),

                              const Divider(
                                color: Colors.black,
                              ),

                              const SizedBox(height: 10),

                              NowThen(
                                nowImage:
                                    "assets/images/Activities/HandleIt/Now1.png",
                                thenImage:
                                    "assets/images/Activities/HandleIt/Then1.png",
                                nowText: "умываемся",
                                thenText: "вытираемся",
                              ),

                              

                              const SizedBox(height: 30),

                              NowThen(
                                nowImage:
                                    "assets/images/Activities/HandleIt/Now2.png",
                                thenImage:
                                    "assets/images/Activities/HandleIt/Then2.png",
                                nowText: "одеваемся",
                                thenText: "гуляем",
                              ),

                              const SizedBox(height: 30),

                              NowThen(
                                nowImage:
                                    "assets/images/Activities/HandleIt/Now3.png",
                                thenImage:
                                    "assets/images/Activities/HandleIt/Then3.png",
                                nowText: "обед",
                                thenText: "мультик",
                              ),

                              const SizedBox(height: 30),

                              NowThen(
                                nowImage:
                                    "assets/images/Activities/HandleIt/Now4.png",
                                thenImage:
                                    "assets/images/Activities/HandleIt/Then4.png",
                                nowText: "моя игра",
                                thenText: "твоя любимая игра",
                              ),

                              const SizedBox(height: 100),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            Positioned(
              bottom: 30,
              left: 0,
              right: 0,
              child: buildPageIndicator(),
            ),

            Positioned(
              bottom: 150,
              left: 0,
              right: 0,
              child: buildTapHint(),
            ),

            const BackArrow(),
          ],
        ),
      ),
    );
  }
}


class NowThen extends StatefulWidget {
  final String nowImage;
  final String thenImage;
  final String nowText;
  final String thenText;

  const NowThen({
    super.key,
    required this.nowImage,
    required this.thenImage,
    required this.nowText,
    required this.thenText,
  });

  @override
  State<NowThen> createState() => _NowThenState();
}

class _NowThenState extends State<NowThen> {
  int currentCard = 0;

  Widget dot(bool active) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: active ? 22 : 8,
      height: 8,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: active
            ? const Color.fromARGB(255, 142, 100, 255)
            : Colors.black26,
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 450,
      child: Column(
        children: [
           
          Text(
            currentCard == 0
                ? "Сейчас ${widget.nowText}"
                : "Потом ${widget.thenText}",
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w900,
            ),
          ),

          const SizedBox(height: 10),

           
          SizedBox(
            height: 250,
            width: 360,
            child: PageView(
              onPageChanged: (page) {
                setState(() {
                  currentCard = page;
                });
              },
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.asset(
                    widget.nowImage,
                    fit: BoxFit.fill,
                  ),
                ),

                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.asset(
                    widget.thenImage,
                    fit: BoxFit.fill,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

           
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              dot(currentCard == 0),
              dot(currentCard == 1),
            ],
          ),
        ],
      ),
    );
  }
}