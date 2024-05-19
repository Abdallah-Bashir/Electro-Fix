import 'package:flutter/material.dart';

class ElectroFixNameAndLogo extends StatelessWidget {
  const ElectroFixNameAndLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 8,
        ),
        Text(
          "Electro Fix",
          style:  TextStyle(
              fontSize: 24, fontWeight: FontWeight.w700, color: Colors.black),
        )
      ],
    );
  }
}
