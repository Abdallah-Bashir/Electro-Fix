import 'package:electro_fix_application/core/theme/colors.dart';
import 'package:electro_fix_application/features/create_post/presentation_layer/screens/create_post_page.dart';
import 'package:flutter/material.dart';

class PostButton extends StatelessWidget {
  const PostButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const CreatePost(),
          ),
        );
      },
      style: ButtonStyle(
        backgroundColor: const MaterialStatePropertyAll(ColorManager.mainColor),
        shape: MaterialStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        overlayColor: MaterialStatePropertyAll(Colors.grey[300]),
        surfaceTintColor: const MaterialStatePropertyAll(ColorManager.mainColor),
        padding: const MaterialStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        ),
        minimumSize: const MaterialStatePropertyAll(Size(80, 30)),
      ),
      child: const Text(
        "Post",
        style: TextStyle(
            color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }
}
