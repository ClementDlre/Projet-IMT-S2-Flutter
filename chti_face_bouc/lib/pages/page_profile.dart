import 'dart:io';

import 'package:chti_face_bouc/modeles/constantes.dart';
import 'package:chti_face_bouc/pages/page_modifier_profil.dart';
import 'package:chti_face_bouc/services_firebase/service_authentification.dart';
import 'package:chti_face_bouc/services_firebase/service_firestore.dart';
import 'package:chti_face_bouc/widgets/avatar.dart';
import 'package:chti_face_bouc/widgets/widget_post.dart';
import 'package:chti_face_bouc/widgets/widget_vide.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../modeles/membre.dart';
import '../modeles/post.dart';
import '../widgets/bouton_camera.dart';

class PageProfile extends StatefulWidget {
  const PageProfile({super.key, required this.membre});
  final Membre membre;

  @override
  State<PageProfile> createState() => _PageProfileState();
}

class _PageProfileState extends State<PageProfile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
    body: StreamBuilder<QuerySnapshot>(
        stream: ServiceFirestore().postForMember(widget.membre.id),
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot){
          if (snapshot.connectionState == ConnectionState.waiting || !snapshot.hasData || snapshot.data == null) {
            return EmptyBody();
          }

          final data = snapshot.data;
          final docs = data?.docs;
          final length = docs?.length  ?? 0;
          final isMe = ServiceAuthentification().isMe(widget.membre.id);
          final indexToAdd = (isMe) ? 2 : 1;
          return ListView.builder(
              itemCount: length + indexToAdd,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return Column(
                    children: [
                      Container(
                        child: Stack(
                          alignment: Alignment.bottomLeft,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Stack(
                                  children: [
                                    // ------------Image
                                    Container(
                                      height: 200,
                                      width: MediaQuery.of(context).size.width,
                                      color: Theme.of(context).colorScheme.primaryContainer,
                                      child: const Center(),
                                    ),
                                    (isMe)
                                      ? BoutonCamera(
                                        type: coverPictureKey,
                                        membreId: widget.membre.id
                                      )
                                        : Center()
                                  ],
                                ),
                                const SizedBox(height: 25),
                              ],
                            ),
                            Stack(
                              alignment: Alignment.bottomRight,
                              children: [
                                Avatar(
                                    radius: 75,
                                    url: widget.membre.profilePicture
                                ),
                                (isMe)
                                    ? BoutonCamera(
                                    type: profilePictureKey,
                                    membreId: widget.membre.id
                                )
                                    : Center()
                              ],
                            )
                          ],
                        ),
                      ),
                      Text(
                        widget.membre.fullName,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const Divider(),
                      Text(widget.membre.description,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      (isMe)
                        ? OutlinedButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(builder: (context) => PageModifierProfil(membre: widget.membre,)),
                            );
                          },
                            child: const Text("Modifier le profil"),
                          )
                        : Center(),
                      const Divider(),
                    ],
                  );
                } else {
                  final doc = snapshot.data!.docs;
                  final resIndex = index - indexToAdd;

                  if (resIndex < 0 || resIndex >= doc.length) {
                    return const SizedBox();
                  }

                  final current = doc[resIndex];
                  final post = Post(
                    reference: current.reference,
                    id: current.id,
                    map: current.data() as Map<String,dynamic>,
                  );
                  return WidgetPost(post: post);
                }
              }
          );
        }
    ),
    );
  }
}
