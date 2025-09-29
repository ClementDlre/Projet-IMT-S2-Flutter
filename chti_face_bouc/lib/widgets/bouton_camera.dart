import 'dart:io';

import 'package:chti_face_bouc/modeles/constantes.dart';
import 'package:chti_face_bouc/services_firebase/service_firestore.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class BoutonCamera extends StatelessWidget {
  final String type;
  final String membreId;

  const BoutonCamera({
    Key? key,
    required this.type,
    required this.membreId,
  }) : super(key: key);

  _takePicture(ImageSource source, String type) async {
    final XFile? xFile = await ImagePicker().pickImage(source: ImageSource.gallery, maxWidth: 500);
    if(xFile == null) return;

    final File file = File(xFile.path);

    ServiceFirestore().updateImage(
        file: file,
        folder: memberCollectionKey,
        memberId: membreId,
        imageName: type,
    );
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.camera_alt),
      onPressed: () {
        _takePicture(ImageSource.gallery, type);
      },
    );
  }
}
