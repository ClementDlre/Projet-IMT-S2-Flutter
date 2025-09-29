import 'package:chti_face_bouc/pages/page_authentification.dart';
import 'package:chti_face_bouc/services_firebase/service_firestore.dart';
import 'package:flutter/material.dart';

import '../modeles/constantes.dart';
import '../modeles/membre.dart';
import '../services_firebase/service_authentification.dart';

class PageModifierProfil extends StatefulWidget {
  const PageModifierProfil({super.key, required this.membre});

  final Membre membre;

  @override
  State<PageModifierProfil> createState() => _PageModifierProfilState();
}

class _PageModifierProfilState extends State<PageModifierProfil> {
  TextEditingController surnameController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  _onValidate(){
    FocusScope.of(context).requestFocus(FocusNode());
    Map<String,dynamic> map = {};
    final membre = widget.membre;
    if(nameController.text.isNotEmpty && nameController.text != membre.name){
      map[nameKey] = nameController.text;
    }
    if(surnameController.text.isNotEmpty && surnameController.text != membre.surname){
      map[surnameKey] = surnameController.text;
    }
    if(descriptionController.text.isNotEmpty && descriptionController.text != membre.description) {
      map[descriptionKey] = descriptionController.text;
    }
    ServiceFirestore().updateMember(id: membre.id, data: map);
  }

  @override
  void initState() {
    super.initState();
    surnameController.text = widget.membre.surname;
    nameController.text = widget.membre.name;
    descriptionController.text = widget.membre.description;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Modifier le profil"),
        actions: [
          TextButton(
              onPressed: _onValidate,
              child: Text("Valider"),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          child: Column(
            children: [
              TextField(
                controller: surnameController,
                decoration: const InputDecoration(labelText: "Prénom"),
              ),
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Nom"),
              ),
              TextField(
                controller: descriptionController,
                decoration: const InputDecoration(labelText: "Description"),
              ),
              ElevatedButton(onPressed: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: Text("Déconnexion"),
                      content: Text("Voulez-vous vous déconnecter ?"),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: Text("Non"),
                        ),
                        TextButton(
                          onPressed: () async {
                            await ServiceAuthentification().signOut();
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => const PageAuthentification()),
                          );
                        },
                          child: Text("Oui"),
                        ),
                      ],
                    );
                  },
                );
              },
                child: Text("Se déconnecter"),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    surnameController.dispose();
    nameController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

}
