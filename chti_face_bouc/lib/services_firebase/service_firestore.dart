import 'dart:io';
import 'package:chti_face_bouc/modeles/membre.dart';
import 'package:chti_face_bouc/services_firebase/service_authentification.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import '../modeles/constantes.dart';
import '../modeles/post.dart';
import 'service_storage.dart';

class ServiceFirestore {

  // Accès à la BDD
  static final instance = FirebaseFirestore.instance;

  //Accès spécifique collection
  final firestoreMember = instance.collection(memberCollectionKey);
  final firestorePost = instance.collection(postCollectionKey);
  final firestoreComments = instance.collection(commentCollectionKey);

  //Ajouter un membre
  addMember({required String id, required Map<String, dynamic> data}) {
    firestoreMember.doc(id).set(data);
  }

  //Mettre à jour un membre
  updateMember({required String id, required Map<String, dynamic> data}) {
    firestoreMember.doc(id).update(data);
  }

  //stockage et mise à jour d'une image
  updateImage(
      {required File file,
        required String folder,
        required String memberId,
        required String imageName}) {
    ServiceStorage().
    addImage(
        file: file, folder: folder, userId: memberId, imageName: imageName)
    .then((imageUrl) {
      updateMember(id: memberId, data: {imageName: imageUrl});
    });
  }

  specificMember(String memberId) {
    return firestoreMember.doc(memberId).snapshots();
  }

  allPosts() => firestorePost.orderBy(dateKey, descending: true).snapshots();

  postForMember(String id) => firestorePost.where(memberIdKey, isEqualTo: id).orderBy(dateKey, descending: true).snapshots();

  allMembers() => firestoreMember.snapshots();

  createPost(
      {
      required Membre membre,
      required String text,
      required XFile? image,
      }) async {
    final date = DateTime.now().millisecondsSinceEpoch;
    Map<String,dynamic> map = {
      memberIdKey: membre.id,
      likesKey: [],
      dateKey: date,
      textKey: text,
    };
    if (image != null) {
      final File file = File(image.path);
      final url = await ServiceStorage().addImage(
          file: file,
          folder: postCollectionKey,
          userId: membre.id,
          imageName: date.toString(),
      );
      map[postImageKey] = url;
      firestorePost.doc().set(map);
    } else {
      firestorePost.doc().set(map);
    }
  }

  addLike({required String membreID, required Post post}) {
    if (post.likes.contains(membreID)) {
      post.reference.update({likesKey: FieldValue.arrayRemove([membreID])});
    } else {
      post.reference.update({likesKey: FieldValue.arrayUnion([membreID])});
    }
  }

  addComment({required Post post, required String text})  {
    final membreId = ServiceAuthentification().myId;
    if(membreId == null) return;
    Map<String, dynamic> map = {
      memberIdKey: membreId,
      dateKey: DateTime.now().millisecondsSinceEpoch,
      textKey: text,
    };
    print(post.id);
    print(text);
    print(membreId);

    post.reference.collection(commentCollectionKey).doc().set(map);

  }

  postComment({required String postId}) {
    return firestorePost.doc(postId).collection(commentCollectionKey).orderBy(dateKey, descending: true).snapshots();
  }

  sendNotification({required String to, required String text, required String postId}) {
  final membreId = ServiceAuthentification().myId;
  if (membreId == null) return;
  Map<String, dynamic> map = {
    dateKey: DateTime.now().millisecondsSinceEpoch,
    isReadyKey: false,
    fromKey: membreId,
    textKey: text,
    postIdKey: postId
  };
  firestoreMember.doc(to).collection(notificationCollectionKey).doc().set(map);
  }

  markRead(DocumentReference reference) {
    reference.update({isReadyKey: true});
  }

  notificationForUser(String id){
    return firestoreMember.doc(id).collection(notificationCollectionKey).orderBy(dateKey, descending: true).snapshots();
  }

}