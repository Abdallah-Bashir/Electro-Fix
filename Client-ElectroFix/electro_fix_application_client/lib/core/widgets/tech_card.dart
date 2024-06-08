import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electro_fix_application/core/widgets/request_button.dart';
import 'package:electro_fix_application/core/widgets/save_button.dart';
import 'package:flutter/material.dart';

class TechnicianCard extends StatefulWidget {
  const TechnicianCard({super.key, required this.technician});

  final DocumentSnapshot technician;

  @override
  State<TechnicianCard> createState() => _TechnicianCardState();
}

class _TechnicianCardState extends State<TechnicianCard> {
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
                  backgroundColor: Colors.teal,
                ),
                const SizedBox(
                  width: 8,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.technician.get("username"),
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      widget.technician.get("location") +
                          " , " +
                          widget.technician.get("specialization"),
                      style: TextStyle(fontSize: 15, color: Colors.grey[500]),
                    )
                  ],
                )
              ],
            ),
            const SizedBox(
              height: 8,
            ),
             Text(
              widget.technician.get("bio"),
              style: const TextStyle(fontSize: 16),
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
