import 'package:flutter/material.dart';

class SocialButtons extends StatelessWidget {
  const SocialButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 35,
          height: 35,

          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
          ),
          child: Image.asset(
            "assets/pngtree-facebook-icon-png-image_3584837.jpg",
            fit: BoxFit.contain,
          ),
        ),
        SizedBox(width: 40),
        Container(
          width: 35,
          height: 35,

          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
          ),
          child: Image.asset(
            "assets/Logo_of_Twitter.svg-2.png",
            fit: BoxFit.contain,
          ),
        ),
        SizedBox(width: 40),
        Container(
          width: 35,
          height: 35,

          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
          ),
          child: Image.asset(
            "assets/Logo-google-icon-PNG.png",
            fit: BoxFit.contain,
          ),
        ),
      ],
    );
  }
}
