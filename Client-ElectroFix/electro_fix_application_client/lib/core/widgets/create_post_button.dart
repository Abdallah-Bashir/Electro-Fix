// ignore_for_file: use_build_context_synchronously

import 'package:electro_fix_application/core/theme/colors.dart';
import 'package:flutter/material.dart';

class CreatePostButton extends StatefulWidget {
  const CreatePostButton({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  State<CreatePostButton> createState() => _CreatePostButtonState();
}

class _CreatePostButtonState extends State<CreatePostButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: widget.onPressed,
      style: ButtonStyle(
        backgroundColor: const WidgetStatePropertyAll(Colors.teal),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        overlayColor: WidgetStatePropertyAll(Colors.grey[300]),
        surfaceTintColor: const WidgetStatePropertyAll(ColorManager.mainColor),
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        ),
        minimumSize: const WidgetStatePropertyAll(Size(80, 30)),
      ),
      child: const Text(
        "Create Post",
        style: TextStyle(
            color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }
}
