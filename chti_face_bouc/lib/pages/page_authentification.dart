import 'package:chti_face_bouc/pages/page_application.dart';
import 'package:chti_face_bouc/pages/page_navigation.dart';
import 'package:chti_face_bouc/services_firebase/service_authentification.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class PageAuthentification extends StatefulWidget {
  const PageAuthentification({super.key});


  @override
  State<PageAuthentification> createState() => _PageAuthentificationState();
}

class _PageAuthentificationState extends State<PageAuthentification> {
  late bool accountExists = false;
  TextEditingController mailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController surnameController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  String? _messageErreur;


  _onSelectedChanged(Set<bool> newValue) {
    setState(() {
      accountExists = newValue.first;
    });
  }

  _handleAuth() async {
    ServiceAuthentification authentification = ServiceAuthentification();
    String? id;

    setState(() {
      _messageErreur = null;
    });


    try{
      if(accountExists==true){
        id = await authentification.signIn(email: mailController.text, password: passwordController.text);
      } else {
        id = await authentification.createAccount(email: mailController.text, password: passwordController.text, surname: surnameController.text, name: nameController.text);
      }
      if (id != null) {
        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context) => const PagePrincipale(title: 'Accueil Chti Face Bouc')));
            //MaterialPageRoute(builder: (context) => PageNavigation()));
            }
    } on FirebaseAuthException catch (e) {
      setState(() {
        _messageErreur = e.message ?? "Erreur inconnue.";
      });
    }

  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text('Connexion Chti Face Bouc'),
        ),
        body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image(image:AssetImage('assets/logo-vf.png'),height: 250, width: 270,),
              const SizedBox(height: 24),
              SegmentedButton(
                  segments: const <ButtonSegment<bool>>[
                    ButtonSegment(value: true, label: Text('Se connecter')),
                    ButtonSegment(value: false, label: Text('Créer un compte')),
                  ],
                  selected: {accountExists},
                  onSelectionChanged: _onSelectedChanged,
              ),
              const SizedBox(height: 24),
              if(_messageErreur != null)
                Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(
                      _messageErreur!,
                      style: TextStyle(color: Colors.red),
                      textAlign: TextAlign.center,
                    ),
                ),
              Card(
                child: Container(
                  child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          TextField(
                            controller: mailController,
                            keyboardType: TextInputType.emailAddress,
                            decoration: InputDecoration(
                              hintText: 'Adresse mail',
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextField(
                            controller: passwordController,
                            obscureText: true,
                            keyboardType: TextInputType.visiblePassword,
                            decoration: InputDecoration(
                              hintText: 'Mot de passe',
                            ),
                          ),
                          accountExists
                              ? const SizedBox()
                          : Column(
                            children: [
                              const SizedBox(height: 16),
                              TextField(
                                controller: nameController,
                                keyboardType: TextInputType.text,
                                decoration: InputDecoration(
                                  hintText: 'Prénom',
                                ),
                              ),
                              const SizedBox(height: 16),
                              TextField(
                                controller: surnameController,
                                keyboardType: TextInputType.text,
                                decoration: InputDecoration(
                                  hintText: 'Nom',
                                ),
                              ),
                            ],
                          ),


                        ],
                      ),
                    ),
                  )
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _handleAuth,
                child: Text(accountExists ? "Se connecter" : "Créer un compte"),
              )
              ],
              ),
        )
    ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    surnameController.dispose();
    mailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
