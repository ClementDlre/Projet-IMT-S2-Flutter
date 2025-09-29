import 'package:chti_face_bouc/modeles/formatage_date.dart';
import 'package:chti_face_bouc/pages/page_detail_post.dart';
import 'package:chti_face_bouc/services_firebase/service_authentification.dart';
import 'package:chti_face_bouc/services_firebase/service_firestore.dart';
import 'package:chti_face_bouc/widgets/widget_vide.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../modeles/membre.dart';
import '../modeles/post.dart';
import 'avatar.dart';

class WidgetPost extends StatelessWidget {
  final Post post;
  const WidgetPost({super.key, required this.post});



  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot>(
        stream: ServiceFirestore().specificMember(post.member),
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



        return Card(
          elevation: 8,
          child: Container(
            padding: const EdgeInsets.all(5),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.all(5),
                  child: Row(
                    children: [
                      if (membre.profilePicture.isNotEmpty)
                        Avatar(radius: 15, url: membre.profilePicture),
                      SizedBox(width: 5,),
                      Text('${membre.fullName}', style: const TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(width: 5,),
                      Text('${FormatageDate().formatted(post.date)}'),
                    ],
                  ),
                ),
                if (post.imageUrl.isNotEmpty)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(post.imageUrl),
                  ),
                const SizedBox(height: 12),
                Text(post.text),
                const SizedBox(height: 12),
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      onPressed: () {
                        ServiceFirestore().addLike(membreID: ServiceAuthentification().myId as String, post: post);
                      },
                      icon: Icon(
                        Icons.star,
                        color: (post.likes.contains(ServiceAuthentification().myId!))
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                    Text('${post.likes.length} Likes'),
                    IconButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => PageDetailPost(post: post)),
                        );
                      },
                      icon: const Icon(Icons.messenger),
                    ),
                    const Text('Commenter')
                  ],
                )
              ],
            ),
          ),
        );
      }
    );
  }
}
