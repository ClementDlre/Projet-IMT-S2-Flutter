import 'package:chti_face_bouc/services_firebase/service_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../modeles/constantes.dart';

class ServiceAuthentification {

  final instance = FirebaseAuth.instance;

  Future<String?> signIn({required String email, required String password}) async {
    try {
      UserCredential userCredential  = await FirebaseAuth.instance.signInWithEmailAndPassword(email: email ?? "", password: password ?? "",);
      return userCredential.user?.uid;
    }on FirebaseAuthException catch (e) {
      throw e;
    }
  }

  Future<String?> createAccount({
    required String email,
    required String password,
    required String surname,
    required String name
  }) async {
    try {
      UserCredential userCredential = await instance.createUserWithEmailAndPassword(email: email, password: password,);

      final String? uid = userCredential.user?.uid;

      if (uid != null) {
        Map<String, dynamic> memberData = {
          memberIdKey: uid,
          nameKey: name,
          surnameKey: surname,
          profilePictureKey: '',
          coverPictureKey: '',
          descriptionKey: '',
        };
        await ServiceFirestore().addMember(id: uid, data: memberData);
      }
      return uid;

    } on FirebaseAuthException catch (e) {
      throw e;
    }
  }

  Future<bool> signOut() async {
    try{
      await instance.signOut();
      return true;
    } on FirebaseAuthException catch (e) {
      print(e.message);
      return false;
    }
  }

  String? get myId => instance.currentUser?.uid;

  bool isMe(String profileId) {
    if(myId==profileId){
      return true;
    } else {
      return false;
    }
  }
}