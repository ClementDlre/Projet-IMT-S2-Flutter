import 'package:chti_face_bouc/pages/page_authentification.dart';
import 'package:chti_face_bouc/pages/page_navigation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services_firebase/service_authentification.dart';

class PagePrincipale extends StatefulWidget {
  const PagePrincipale({super.key, required this.title});

  final String title;
  
  @override
  State<PagePrincipale> createState() => _PagePrincipaleState();
}

class _PagePrincipaleState extends State<PagePrincipale> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        actions: [
          IconButton(
              onPressed: () async {
                await ServiceAuthentification().signOut();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const PageAuthentification()),
                );
              },
              icon: Icon(Icons.logout))
        ],
      ),
      body: StreamBuilder<User?>(
          stream: FirebaseAuth.instance.userChanges(),
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            return (snapshot.hasData)
                ? PageNavigation()
                : const Center(child: Text("Non connecté"));
          },
      ),
    );
  }
}
