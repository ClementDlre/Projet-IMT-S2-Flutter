import 'package:chti_face_bouc/widgets/avatar.dart';
import 'package:flutter/material.dart';

import '../modeles/membre.dart';

class EnteteMembre extends StatelessWidget {
  const EnteteMembre({super.key, required this.membre});

  final Membre membre;

  @override
  Widget build(BuildContext context) {
      return Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (membre.profilePicture.isNotEmpty)
                  Avatar(radius: 24, url: membre.profilePicture),
                SizedBox(width: 5,),
                Text("${membre.fullName}",
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            )
          ],
        ),
      );
  }
}