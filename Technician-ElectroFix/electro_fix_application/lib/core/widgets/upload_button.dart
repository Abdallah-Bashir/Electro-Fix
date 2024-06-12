import 'package:electro_fix_application/core/theme/colors.dart';
import 'package:flutter/material.dart';

class UploadButton extends StatefulWidget {
  const UploadButton(
      {super.key,
      required this.onPressed,
      required this.icon,
      required this.label});

  final VoidCallback onPressed;
  final Icon icon;
  final Text label;

  @override
  State<UploadButton> createState() => _UploadButtonState();
}

class _UploadButtonState extends State<UploadButton> {
  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: widget.onPressed,
      label: widget.label,
      icon: widget.icon,
      style: TextButton.styleFrom (
      overlayColor: Colors.grey[500],
      iconColor: ColorManager.mainBlue,
      surfaceTintColor: Colors.white,
      ),
    );
  }
}
