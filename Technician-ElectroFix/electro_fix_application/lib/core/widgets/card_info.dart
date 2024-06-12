import 'package:flutter/material.dart';

class CardInformation extends StatelessWidget {
  final String hintText;
  final String info;
  final Icon prefixIcon;
  const CardInformation({
    super.key,
    required this.hintText,
    required this.info,
    required this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey[100],
      surfaceTintColor: Colors.grey[100],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 0,
      child: ListTile(
        leading: prefixIcon,
        title: Text(
          hintText,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          info,
          style: const TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
