import 'package:electro_fix_application/core/theme/colors.dart';
import 'package:flutter/material.dart';

class SaveAndUnsaveButton extends StatelessWidget {
  final String name;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? overlayColor;
  final Icon? icon;
  final Color? iconColor;
  final Color? textColor;
  const SaveAndUnsaveButton({
    super.key,
    required this.name,
    required this.onPressed,
    this.backgroundColor,
    this.overlayColor,
    this.icon,
    this.iconColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: icon ?? const Icon(Icons.save_alt_rounded),
      label: Text(
        name,
        style: TextStyle(
            color: textColor ?? const Color(0xff171A1F),
            fontWeight: FontWeight.bold,
            fontSize: 14),
      ),
      style: ButtonStyle(
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 5.0, vertical: 5.0),
        ),
        minimumSize: const WidgetStatePropertyAll(Size(50, 20)),
        backgroundColor: WidgetStatePropertyAll(
          backgroundColor ?? ColorManager.backgroundcolorofformfield,
        ),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        overlayColor: WidgetStatePropertyAll(
          overlayColor ?? Colors.grey[100],
        ),
        iconColor: WidgetStatePropertyAll(iconColor ?? Colors.black),
      ),
    );
  }
}
