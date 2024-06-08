// ignore_for_file: use_build_context_synchronously

import 'package:electro_fix_application/core/theme/colors.dart';
import 'package:electro_fix_application/core/widgets/request_button.dart';
import 'package:electro_fix_application/core/widgets/save_and_unsave_button.dart';
import 'package:flutter/material.dart';

class CardTest extends StatefulWidget {
  final String username;
  final String location;
  final String address;
  final String deviceType;
  final String description;

  const CardTest({
    super.key,
    required this.username,
    required this.location,
    required this.address,
    required this.deviceType,
    required this.description,
  });

  @override
  State<CardTest> createState() => _CardTestState();
}

class _CardTestState extends State<CardTest> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  backgroundColor: ColorManager.mainBlue,
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.username,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      widget.location,
                      style: TextStyle(fontSize: 15, color: Colors.grey[500]),
                    ),
                    Text(
                      widget.address,
                      style: TextStyle(fontSize: 15, color: Colors.grey[500]),
                    )
                  ],
                )
              ],
            ),
            const SizedBox(height: 8),
            Text(
              widget.deviceType,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              widget.description,
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                RequestButton(
                  name: "Unsave",
                  onPressed: () {},
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
