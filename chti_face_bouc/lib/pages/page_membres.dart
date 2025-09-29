import 'package:chti_face_bouc/pages/page_profile.dart';
import 'package:chti_face_bouc/widgets/entete_membre.dart';
import 'package:chti_face_bouc/widgets/widget_vide.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../modeles/membre.dart';
import '../services_firebase/service_firestore.dart';

class PageMembres extends StatefulWidget {
  const PageMembres({super.key});

  @override
  State<PageMembres> createState() => _PageMembresState();
}

class _PageMembresState extends State<PageMembres> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: ServiceFirestore().allMembers(),
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if(!snapshot.hasData){
            return EmptyBody();
          }

          final doc = snapshot.data;
          final docs = doc?.docs;
          final length = docs?.length  ?? 0;

          return ListView.separated(
              itemCount: length,
              separatorBuilder: (context, index) =>const Divider(),
              itemBuilder: (context, index) {
                final current = docs![index];
                final membre = new Membre(
                    reference: current.reference,
                    id: current.id,
                    map: current.data() as Map<String, dynamic>
                );
                return InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) {
                          return PageProfile(membre: membre);
                        })
                    );
                  },
                  child: EnteteMembre(membre: membre),
                );
              },
          );
        }
    );
  }
}
