import 'package:chti_face_bouc/modeles/notification.dart';
import 'package:chti_face_bouc/services_firebase/service_firestore.dart';
import 'package:chti_face_bouc/widgets/widget_notif.dart';
import 'package:chti_face_bouc/widgets/widget_vide.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../modeles/formatage_date.dart';
import '../modeles/membre.dart';
import '../modeles/notification.dart' as nt;


class PageNotif extends StatefulWidget {
  final Membre membre;
  const PageNotif({super.key, required this.membre});

  @override
  State<PageNotif> createState() => _PageNotifState();
}

class _PageNotifState extends State<PageNotif> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: ServiceFirestore().notificationForUser(widget.membre.id),
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const EmptyBody();
          } else if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("Aucune notification"));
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
              final notif = new nt.Notification(
                reference: current.reference,
                id: current.id,
                data: current.data() as Map<String, dynamic>
              );
              return WidgetNotif(notif: notif);
            },
          );
        }
    );
  }
}
