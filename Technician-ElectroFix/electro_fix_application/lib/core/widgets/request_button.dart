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
        backgroundColor: const MaterialStatePropertyAll(
            ColorManager.backgroundcolorofformfield),
        shape: MaterialStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        overlayColor: MaterialStatePropertyAll(
          Colors.grey[100],
        ),
      ),
      child: Text(
        name,
        style: const TextStyle(
            color: Color(0xff171A1F),
            fontWeight: FontWeight.bold,
            fontSize: 15),
      ),
    );
  }
}
