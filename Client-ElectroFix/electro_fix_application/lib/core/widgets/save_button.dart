import 'package:electro_fix_application/core/theme/colors.dart';
import 'package:flutter/material.dart';

class SaveButton extends StatelessWidget {
  final String name;
  const SaveButton({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: () {},
      icon: const Icon(Icons.save_alt_rounded),
      label: const Text(
        "Save",
        style: TextStyle(
            color: Colors.white,
            //fontWeight: FontWeight.bold,
            fontSize: 15),
      ),
      style: ButtonStyle(
        backgroundColor: const MaterialStatePropertyAll(ColorManager.mainColor),
        shape: MaterialStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        iconColor: const MaterialStatePropertyAll(Colors.white),
        iconSize: const MaterialStatePropertyAll(20),
        padding: const MaterialStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 12.0, vertical: 5.0),
        ),
        minimumSize: const MaterialStatePropertyAll(Size(100, 20)),
        overlayColor: MaterialStatePropertyAll(Colors.grey[300]),
      ),
    );
  }
}
