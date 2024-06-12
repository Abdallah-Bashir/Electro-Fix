import 'package:electro_fix_application/core/theme/colors.dart';
import 'package:flutter/material.dart';

class RequestButton extends StatelessWidget {
  final String name;
  final VoidCallback onPressed;
  const RequestButton({
    super.key,
    required this.name,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: ButtonStyle(
        backgroundColor: const WidgetStatePropertyAll(
          ColorManager.mainBlue,
        ),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        overlayColor: WidgetStatePropertyAll(
          Colors.grey[100],
        ),
      ),
      child: Text(
        name,
        style: const TextStyle(
            color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
      ),
    );
  }
}
