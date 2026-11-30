import 'package:flutter/material.dart';
import 'package:app/AgeSelection.dart';
import 'package:app/AuWidgets/CommonWidgets.dart';
import 'package:app/AuWidgets/FlipCard.dart';

class GameIdea {
  final String image;
  final String title;
  final String text;
  final Color accentColor;

  const GameIdea({
    required this.image,
    required this.title,
    required this.text,
    required this.accentColor,
  });
}

const gameIdeas = [
  GameIdea(
    image: 'assets/images/game/cubes.png',
    title: 'Кубики',
    text: 'Стройте башни, дома и гаражи.',
    accentColor: Color(0xFFFFC857),
  ),

  GameIdea(
    image: 'assets/images/game/cars.png',
    title: 'Машинки',
    text: 'Без кнопок и музыки — просто катать.',
    accentColor: Color(0xFF8ED1FC),
  ),

  GameIdea(
    image: 'assets/images/game/dolls.png',
    title: 'Куклы',
    text: 'Кормить, одевать и укладывать спать.',
    accentColor: Color(0xFFFFA8C5),
  ),

  GameIdea(
    image: 'assets/images/game/dishes.png',
    title: 'Посуда',
    text: 'Готовить вместе и кормить игрушки.',
    accentColor: Color(0xFFB8E9C0),
  ),

  GameIdea(
    image: 'assets/images/game/animals.png',
    title: 'Фигурки животных',
    text: 'Придумывать сюжеты и звуки животных.',
    accentColor: Color(0xFFC8B6FF),
  ),

  GameIdea(
    image: 'assets/images/game/garage.png',
    title: 'Гараж или домик',
    text: 'Придумывать простые сюжеты для игры.',
    accentColor: Color(0xFFFFB88A),
  ),

  GameIdea(
    image: 'assets/images/game/instruments.png',
    title: 'Музыкальные инструменты',
    text: 'Играть вместе под любимые песни.',
    accentColor: Color(0xFFA7E8E0),
  ),
];

class LetsPlay extends StatelessWidget {
  final AgeGroup age;

  const LetsPlay(this.age, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
           
           
           

          Positioned.fill(
            child: Opacity(
              opacity: 0.7,
              child: Image.asset(
                'assets/images/background.png',
                fit: BoxFit.cover,
              ),
            ),
          ),

           
           
           

          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 20),

                 
                const AppBarAu(
                  text: 'Давай играть',
                  size: 30,
                ),

                const SizedBox(height: 18),

                 
                 
                 

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.92),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 16,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                         
                        Container(
                          width: 50,
                          height: 50,
                          decoration: const BoxDecoration(
                            color: Color(0xFFF3B4F4),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.toys_outlined,
                            size: 27,
                            color: Colors.black87,
                          ),
                        ),

                        const SizedBox(width: 14),

                         
                        const Expanded(
                          child: Text(
                            'Игра — основа мышления, '
                            'воображения и понимания '
                            'окружающего мира!',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              height: 1.4,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                 
                 
                 

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: Row(
                    children: [
                      const Text(
                        'Идеи для игры',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: Container(
                          height: 3,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3B4F4).withOpacity(0.7),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                 
                 
                 

                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.fromLTRB(
                      20,
                      4,
                      20,
                      30,
                    ),
                    physics: const BouncingScrollPhysics(),

                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,

                       
                       
                      childAspectRatio: 0.82,
                    ),

                    itemCount: gameIdeas.length,

                    itemBuilder: (context, index) {
                      final idea = gameIdeas[index];

                      return FlipCard(
                        image: idea.image,
                        title: idea.title,
                        text: idea.text,
                        accentColor: idea.accentColor,
                      );
                    },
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