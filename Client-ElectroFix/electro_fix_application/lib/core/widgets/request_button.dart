import 'package:electro_fix_application/core/theme/colors.dart';
import 'package:flutter/material.dart';

class RequestButton extends StatelessWidget {
  final String name;
  const RequestButton({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {},
      style: ButtonStyle(
        backgroundColor: const MaterialStatePropertyAll(ColorManager.mainColor),
        shape: MaterialStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        overlayColor: MaterialStatePropertyAll(Colors.grey[300]),
        padding: const MaterialStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 12.0, vertical: 5.0),
        ),
        minimumSize: const MaterialStatePropertyAll(Size(90, 20)),
      ),
      child: const Text(
        "Request",
        style: TextStyle(
            color: Colors.white,
            //fontWeight: FontWeight.bold,
            fontSize: 15),
      ),
    );
  }
}
