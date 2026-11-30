import 'dart:math';
import 'package:flutter/material.dart';

class FlipCard extends StatefulWidget {
  final String image;
  final String title;
  final String text;
  final Color accentColor;

  const FlipCard({
    required this.image,
    required this.title,
    required this.text,
    required this.accentColor,
    super.key,
  });

  @override
  State<FlipCard> createState() => _FlipCardState();
}

class _FlipCardState extends State<FlipCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  bool _pressed = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 550),
      vsync: this,
    );

    _animation = Tween<double>(
      begin: 0,
      end: pi,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
  }

   
   
   

  void _flipCard() {
    if (_controller.isCompleted) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
  }

   
   
   

  void _setPressed(bool value) {
    if (_pressed == value) return;

    setState(() {
      _pressed = value;
    });
  }

   
   
   

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

   
   
   

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _flipCard,
      onTapDown: (_) => _setPressed(true),
      onTapUp: (_) => _setPressed(false),
      onTapCancel: () => _setPressed(false),

      child: AnimatedScale(
        scale: _pressed ? 0.975 : 1.0,
        duration: const Duration(milliseconds: 110),

        child: AnimatedBuilder(
          animation: _animation,

          builder: (context, child) {
            final angle = _animation.value;
            final isFront = angle < pi / 2;

            return Transform(
              alignment: Alignment.center,

              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.001)
                ..rotateY(angle),

              child: isFront
                  ? _buildFront()
                  : Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.rotationY(pi),
                      child: _buildBack(),
                    ),
            );
          },
        ),
      ),
    );
  }

   
   
   

  Widget _buildFront() {
    return _card(
      child: Column(
        children: [
           
           
           

          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                10,
                10,
                10,
                4,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),

                child: Image.asset(
                  widget.image,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

           
           
           

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 8,
            ),
            child: Text(
              widget.title,
              textAlign: TextAlign.center,

              maxLines: 2,
              overflow: TextOverflow.ellipsis,

              style: const TextStyle(
                fontSize: 19,
                height: 1.15,
                fontWeight: FontWeight.w800,
                color: Colors.black87,
              ),
            ),
          ),

           
           
           

          Container(
            width: 42,
            height: 4,
            margin: const EdgeInsets.only(bottom: 13),

            decoration: BoxDecoration(
              color: widget.accentColor,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ],
      ),
    );
  }

   
   
   

  Widget _buildBack() {
    return _card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          16,
          14,
          16,
          12,
        ),

        child: Column(
          children: [
             
             
             

            Text(
              widget.title,
              textAlign: TextAlign.center,

              maxLines: 2,
              overflow: TextOverflow.ellipsis,

              style: const TextStyle(
                fontSize: 20,
                height: 1.1,
                fontWeight: FontWeight.w800,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 7),

             
             
             

            Container(
              width: 38,
              height: 4,

              decoration: BoxDecoration(
                color: widget.accentColor,
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            const SizedBox(height: 12),

             
             
             
             
             
             

            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 2,
                  ),

                  child: Text(
                    widget.text,
                    textAlign: TextAlign.center,

                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,

                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.35,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

             
             
             

            SizedBox(
              width: 38,
              height: 38,

              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: widget.accentColor.withOpacity(0.85),
                  shape: BoxShape.circle,
                ),

                child: const Icon(
                  Icons.refresh,
                  size: 20,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

   
   
   

  Widget _card({
    required Widget child,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 16,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(26),
        child: child,
      ),
    );
  }
}