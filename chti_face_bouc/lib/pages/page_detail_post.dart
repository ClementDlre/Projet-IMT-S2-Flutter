import 'package:chti_face_bouc/services_firebase/service_firestore.dart';
import 'package:chti_face_bouc/widgets/liste_commentaire.dart';
import 'package:chti_face_bouc/widgets/widget_post.dart';
import 'package:flutter/material.dart';

import '../modeles/post.dart';

class PageDetailPost extends StatefulWidget {
  final Post post;
  const PageDetailPost({super.key, required this.post});

  @override
  State<PageDetailPost> createState() => _PageDetailPostState();
}

class _PageDetailPostState extends State<PageDetailPost> {
  TextEditingController commentController = TextEditingController();

  @override
  void initState() {
    commentController.text = "";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Commentaires'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            WidgetPost(post: widget.post),
            Padding(
                padding: EdgeInsets.all(10),
                child: Row(
                   children: [
                     Expanded(
                       child: TextField(
                         controller: commentController,
                         decoration: InputDecoration(
                           hintText: 'Commentaire',
                           border: OutlineInputBorder(),
                         ),
                       ),
                     ),
                     IconButton(
                         onPressed: () {
                           ServiceFirestore().addComment(post: widget.post, text: commentController.text);
                           ServiceFirestore().sendNotification(to: widget.post.member, text: commentController.text, postId: widget.post.id);
                           commentController.text = "";
                         },
                         icon: Icon(Icons.send)
                     )
                   ],
                  )
                ),
            SizedBox(
              child: ListeCommentaire(post: widget.post),
            )
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    commentController.dispose();
    super.dispose();
  }

}
