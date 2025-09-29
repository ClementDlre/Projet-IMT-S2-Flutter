import 'package:chti_face_bouc/modeles/commentaire.dart';
import 'package:chti_face_bouc/modeles/formatage_date.dart';
import 'package:chti_face_bouc/services_firebase/service_firestore.dart';
import 'package:chti_face_bouc/widgets/widget_vide.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';

import '../modeles/membre.dart';
import '../modeles/post.dart';

class ListeCommentaire extends StatelessWidget {
  final Post post;
  const ListeCommentaire({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: ServiceFirestore().postComment(postId: post.id),
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot){
          if (snapshot.connectionState == ConnectionState.waiting ) {
            return EmptyBody();
          }
          if(!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text("Aucun commentaire"));
          }

          final doc = snapshot.data;
          final docs = doc?.docs;
          final length = docs?.length  ?? 0;


          return ListView.separated(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              separatorBuilder: (context, index) =>const Divider(),
              itemCount: length,
              itemBuilder: (context, index) {
                final current = docs![index];
                final commentaire = new Commentaire(
                    reference: current.reference,
                    id: current.id,
                    map: current.data() as Map<String, dynamic>
                );
                final membreId = commentaire.map['memberId'];
                final date = FormatageDate().formatted(commentaire.map['date']);

                return StreamBuilder<DocumentSnapshot>(
                    stream: ServiceFirestore().specificMember(membreId),
                    builder: (context,snapshot) {
                      if (!snapshot.hasData || !snapshot.data!.exists) {
                        return const EmptyBody();
                      }
                      final doc = snapshot.data!;
                      final membre = Membre(
                        reference: doc.reference,
                        id: doc.id,
                        map: doc.data() as Map<String, dynamic>,
                      );

                      final fullname = membre.fullName;

                      return ListTile(
                        title: Text(commentaire.map['text'] ?? ''),
                        subtitle: Text("$fullname - $date"),
                      );
                    }
                );
              },
          );
        }
    );
  }
}
