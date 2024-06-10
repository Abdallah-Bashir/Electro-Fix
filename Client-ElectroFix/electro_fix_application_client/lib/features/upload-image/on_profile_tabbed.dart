import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

Future<void> onProfileTabbed(String userID) async {
  final ImagePicker picker = ImagePicker();
  XFile? image = await picker.pickImage(source: ImageSource.gallery);
  if (image == null) return;

  final storageRef = FirebaseStorage.instance.ref();
  final imageRef = storageRef.child('profile_pictures/$userID.jpg');

  try {
    await imageRef.putFile(File(image.path));
    final imageDownloadUrl = await imageRef.getDownloadURL();
    await FirebaseFirestore.instance.collection('Users').doc(userID).update({
      'profilePictureUrl': imageDownloadUrl,
    });
  } catch (e) {
    print('Error uploading profile picture: $e');
  }
}
