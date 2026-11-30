import 'package:flutter/material.dart';

class ActivityTypeCard extends StatelessWidget {
  final String name;
  final VoidCallback onTap;

  const ActivityTypeCard({
    required this.name,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Stack(
      children: [ 
        Card(
          margin: EdgeInsets.zero,
          elevation: 10,
          color: const Color.fromARGB(111, 0, 0, 0),
          shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
                side: BorderSide(
                  color: Colors.black,
                  width: 1,
                ),
              ),
          

          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(30),

            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),

              child: Image.asset(
                name,
                width: 200,
                height: 250,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ]
    );
  }
}

class ActivityTypeCard1 extends StatelessWidget {
  final String name;
  final VoidCallback onTap;

  const ActivityTypeCard1({
    required this.name,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Stack(
      children: [ 
        Card(
          margin: EdgeInsets.zero,
          elevation: 10,
          color: const Color.fromARGB(111, 0, 0, 0),
          shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
                side: BorderSide(
                  color: Colors.black,
                  width: 1,
                ),
              ),
          

          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(30),

            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),

              child: Image.asset(
                name,
                width: 200,
                height: 330,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ]
    );
  }
}

class ActivityTypeCardRow extends StatelessWidget {
  final Widget leftChild;
  final Widget rightChild;

  const ActivityTypeCardRow({
    required this.leftChild,
    required this.rightChild,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        leftChild,
        
        SizedBox(width: 15),
        
        rightChild,
      ],
    );
  }
}

class AppBarAu extends StatelessWidget {
  final String text;
  final double size;

  const AppBarAu({required this.text, required this.size, super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(
          child: Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: size,
            ),
            textAlign: TextAlign.center,
          ),
        ),
    ]);
  }
}

class BackArrow extends StatelessWidget {
  const BackArrow({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 20,
      bottom: 20,
      child: IconButton(
        onPressed: () {
          Navigator.pop(context);
        },
        icon: Image.asset(
          "assets/images/arrow.png",
          width: 120,
          height: 80,
        ),
      ),
    );
  }
}