import 'package:electro_fix_application/core/theme/colors.dart';
import 'package:flutter/material.dart';

class BioTextField extends StatelessWidget {
  const BioTextField({super.key, this.bioController});

  final TextEditingController? bioController;

  @override
  Widget build(BuildContext context) {
    return TextField(
      style: const TextStyle(
          fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black),
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xffFDFDFF),
        isDense: true,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.0),
            borderSide:
                const BorderSide(width: 1.3, color: ColorManager.mainBlue)),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.0),
            borderSide: const BorderSide(width: 1.3, color: Color(0xffEDEDED))),
        errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.0),
            borderSide: const BorderSide(width: 1.3, color: Colors.red)),
        hintText: "Bio",
        hintStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Color(0xFF9E9E9E)),
        prefixIcon: const Icon(Icons.info),
      ),
      controller: bioController,
      maxLength: 200,
    );
  }
}
