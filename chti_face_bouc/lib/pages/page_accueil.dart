import 'package:chti_face_bouc/services_firebase/service_firestore.dart';
import 'package:chti_face_bouc/widgets/widget_post.dart';
import 'package:chti_face_bouc/widgets/widget_vide.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '';
import '../modeles/post.dart';
import '../widgets/widget_post.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: ServiceFirestore().allPosts(),
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if(!snapshot.hasData){
            return EmptyBody();
          }

          final docs = snapshot.data!.docs;

          return ListView.builder(
                  itemCount: snapshot.data!.docs.length,
                  itemBuilder: (context, index) {
                    final doc = docs[index];
                    final post = Post(reference: doc.reference,
                      id: doc.id,
                      map: doc.data() as Map<String, dynamic>,);
                    return WidgetPost(post: post);
                  },
          );
        }
    );
  }
}
