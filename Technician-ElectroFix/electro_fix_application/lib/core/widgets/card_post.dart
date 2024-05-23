import 'package:electro_fix_application/core/theme/colors.dart';
import 'package:electro_fix_application/core/widgets/request_button.dart';
import 'package:electro_fix_application/core/widgets/save_button.dart';
import 'package:electro_fix_application/features/home/data_layer/model/repair_post.dart';
import 'package:flutter/material.dart';

class CardPost extends StatelessWidget {
  final RepairPost repairPost;
  const CardPost({super.key, required this.repairPost});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  backgroundColor: ColorManager.logoColor,
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "username",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      repairPost.location,
                      style: TextStyle(
                          //fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: Colors.grey[400]),
                    ),
                    Text(
                      repairPost.address,
                      style: TextStyle(
                          //fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: Colors.grey[400]),
                    )
                  ],
                )
              ],
            ),
            const SizedBox(height: 8),
            Text(
              repairPost.deviceType,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              repairPost.description,
              style: const TextStyle(fontSize: 14),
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
            )
          ],
        ),
      ),
    );
  }
}
