import 'dart:io';

import 'package:chti_face_bouc/pages/page_accueil.dart';
import 'package:chti_face_bouc/pages/page_application.dart';
import 'package:chti_face_bouc/services_firebase/service_firestore.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../modeles/membre.dart';

class PageEcrirePost extends StatefulWidget {
  const PageEcrirePost({super.key, required this.membre});

  final Membre membre;

  @override
  State<PageEcrirePost> createState() => _PageEcrirePostState();
}

class _PageEcrirePostState extends State<PageEcrirePost> {
  TextEditingController textController = TextEditingController();
  XFile? xFile;

  _sendPost(){
    FocusScope.of(context).requestFocus(FocusNode());
    if (xFile == null && textController.text.isEmpty) return;
    ServiceFirestore().createPost(
        membre: widget.membre,
        text: textController.text,
        image: xFile,
    );
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => PagePrincipale(title: 'Accueil Chti Face Bouc') ),
    );
  }

  _takePic(ImageSource source) async {
    XFile? newFile = await ImagePicker().pickImage(source: source, maxWidth: 500);
    setState(() {
      xFile = newFile;
    });
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Card(
            child: Column(
              children: [
                Padding(
                    padding: EdgeInsets.only(top: 5),
                  child: Row(
                    children: [
                      Icon(Icons.border_color),
                      Text("Ecrire un post"),
                    ],
                    mainAxisAlignment: MainAxisAlignment.end,
                    spacing: 5,
                  ),
                ),
                Divider(
                  height: 25,
                  indent: 10,
                  endIndent: 10,
                ),
                Padding(
                    padding: EdgeInsets.all(5),
                    child: TextField(
                      controller: textController,
                      decoration: InputDecoration(
                        hintText: 'Votre Post',
                        border: OutlineInputBorder(),
                      ),
                    ),
                ),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.file_present),
                      onPressed: () {_takePic(ImageSource.gallery);},),
                    IconButton(
                      icon: const Icon(Icons.camera_alt),
                        onPressed: () {_takePic(ImageSource.camera);},),
                  ],
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                ),
                if(xFile!=null)
                  Padding(
                    padding: EdgeInsets.all(4),
                    child: Image.file(
                      File(xFile!.path),
                      height: 200,
                      width: 200,
                      fit: BoxFit.cover,
                    ),
                  ),

              ],
            ),
          ),
          ElevatedButton(onPressed: _sendPost, child: Text('Envoyer')),
        ],
      ),
    );
  }

  @override
  void dispose() {
    textController.dispose();
    super.dispose();
  }
}
