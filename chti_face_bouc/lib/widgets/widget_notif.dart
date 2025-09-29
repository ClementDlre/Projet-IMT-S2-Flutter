import 'package:chti_face_bouc/modeles/formatage_date.dart';
import 'package:chti_face_bouc/pages/page_detail_post.dart';
import 'package:chti_face_bouc/services_firebase/service_firestore.dart';
import 'package:chti_face_bouc/widgets/entete_membre.dart';
import 'package:chti_face_bouc/widgets/widget_vide.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../modeles/membre.dart';
import '../modeles/notification.dart' as nt;
import '../modeles/post.dart';

class WidgetNotif extends StatelessWidget {
  final nt.Notification notif;

  const WidgetNotif({super.key, required this.notif});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot>(
        stream: ServiceFirestore().specificMember(notif.from),
        builder: (context, snapshot) {
          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const EmptyBody();
          }
          final doc = snapshot.data!;
          final membre = Membre(
            reference: doc.reference,
            id: doc.id,
            map: doc.data() as Map<String, dynamic>,
          );

          return InkWell(
            onTap: () {
              ServiceFirestore().firestorePost.doc(notif.postId).get().then((
                  snapshot) {
                ServiceFirestore().markRead(notif.reference);
                final post = Post(
                  reference: snapshot.reference,
                  id: snapshot.id,
                  map: snapshot.data() as Map<String, dynamic>,
                );
                Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) {
                      return PageDetailPost(post: post);
                    })
                );
              });
            },
            child: Container(
              color: (notif.isRead)
                  ? Colors.green.withValues(alpha: 0.3)
                  : Colors.red.withValues(alpha: 0.3),
              width: MediaQuery
                  .of(context)
                  .size
                  .width,
              margin: const EdgeInsets.only(
                left: 5,
                right: 5,
              ),
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  Text(
                    notif.text, style: TextStyle(fontWeight: FontWeight.bold),),
                  Text(membre.fullName),
                  Text(FormatageDate().formatted(notif.date)),
                ],
              ),
            ),
          );
        }
    );
  }
}


