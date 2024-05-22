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
      label: Text(
        name,
        style: const TextStyle(
            color: Color(0xff171A1F),
            fontWeight: FontWeight.bold,
            fontSize: 15),
      ),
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
          iconColor: const MaterialStatePropertyAll(Colors.black)),
    );
  }
}
