import 'package:electro_fix_application/core/theme/colors.dart';
import 'package:flutter/material.dart';

class CreatePostButton extends StatelessWidget {
  const CreatePostButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      style: ButtonStyle(
        backgroundColor: const MaterialStatePropertyAll(ColorManager.mainColor),
        shape: MaterialStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        overlayColor: MaterialStatePropertyAll(Colors.grey[300]),
        surfaceTintColor:
            const MaterialStatePropertyAll(ColorManager.mainColor),
        padding: const MaterialStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        ),
        minimumSize: const MaterialStatePropertyAll(Size(80, 30)),
      ),
      child: const Text(
        "Create Post",
        style: TextStyle(
            color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }
}
