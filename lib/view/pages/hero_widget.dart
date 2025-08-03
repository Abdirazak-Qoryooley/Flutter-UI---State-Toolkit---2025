import 'package:flutter/material.dart';

class HeroWidget extends StatelessWidget {
  const HeroWidget({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Stack(
        //   alignment: Alignment.center,
        //   children: [
        //     Hero(
        //       tag: 'hero-image',
        //       child: ClipRRect(
        //         borderRadius: BorderRadius.circular(12),
        //         child: Image.asset(
        //           'images/bg.jpg',
        //           colorBlendMode: BlendMode.darken,
        //           color: Colors.teal,
        //         ),
        //       ),
        //     ),
        //      FittedBox(child: Text(title,style: TextStyle(fontSize: 50,letterSpacing: 40,color: Colors.white),))
        //   ],
        // ),
      ],
    );
  }
}
