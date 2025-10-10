import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreServices {
  // instance
  FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get Users by Batch
  Stream<QuerySnapshot> getUsersByBatch(String batch) {
    return _firestore.collection("Users").where("passedOutYear", isEqualTo: batch).snapshots();
  }

  // Get Oppurtunities
  Stream<QuerySnapshot> getOpportunities() {
    // Instead of relying on timestamp which might not be present in all documents,
    // we can simply use snapshots directly which will refresh automatically
    return _firestore
        .collection("Opportunities")
        .snapshots();
  }

  // APPLICANTS
  Stream<QuerySnapshot> getApplicants(String uid) {
    return _firestore
        .collection("Opportunities")
        .doc(uid)
        .collection("Applicants")
        .snapshots();
  }
}