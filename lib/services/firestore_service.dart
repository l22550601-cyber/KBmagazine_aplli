import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference redacteurs =
      FirebaseFirestore.instance.collection('redacteurs');

  // CREATE
  Future addRedacteur(String nom, String specialite) async {
    await redacteurs.add({
      'nom': nom,
      'specialite': specialite,
    });
  }

  // READ
  Stream<QuerySnapshot> getRedacteurs() {
    return redacteurs.snapshots();
  }

  // UPDATE
  Future updateRedacteur(String id, String nom, String specialite) async {
    await redacteurs.doc(id).update({
      'nom': nom,
      'specialite': specialite,
    });
  }

  // DELETE
  Future deleteRedacteur(String id) async {
    await redacteurs.doc(id).delete();
  }
}