import 'package:electro_fix_application/core/widgets/request_button.dart';
import 'package:electro_fix_application/core/widgets/save_button.dart';
import 'package:flutter/material.dart';

import '../theme/colors.dart';

class TechnicianCard extends StatelessWidget {
  const TechnicianCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 5),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  backgroundColor: ColorManager.mainColor,
                ),
                const SizedBox(
                  width: 8,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Abdallah",
                      style:
                          TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "Cairo, Air Conditioner",
                      style: TextStyle(fontSize: 15, color: Colors.grey[400]),
                    )
                  ],
                )
              ],
            ),
            const SizedBox(
              height: 8,
            ),
            const Text(
              "I am abdallah an exprienced technician in air conditioner and i have a lot years of experience in my last work ini fresh company",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            const Row(
              children: [
                RequestButton(name: "Request"),
                SizedBox(
                  width: 30,
                ),
                SaveButton(name: "Save")
              ],
            ),
          ],
        ),
      ),
    );
  }
}
