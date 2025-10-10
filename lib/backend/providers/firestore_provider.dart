import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:hiring_competitions_coordinators_app/backend/services/firestore_services.dart';

class FirestoreProvider extends ChangeNotifier {
  // instance
  FirestoreServices _services = FirestoreServices();

  int _totalOpportunities = 0;
  int get totalOpportunities => _totalOpportunities;

  // Get Users by Batch
  Stream<QuerySnapshot> getUsersByBatch(String batch) {
    return _services.getUsersByBatch(batch);
  }

  Future<int> fetchTotalOpportunitiesCount() async {
    try {
      final querySnapshot = await FirebaseFirestore.instance
          .collection('Opportunities')
          .get();
      _totalOpportunities = querySnapshot.size;
      
      notifyListeners();
      return _totalOpportunities;
    } catch (e) {
      print("Error fetching total opportunities count: $e");
      return 0;
    }
  }

  // Get Opportunities
  Stream<QuerySnapshot> getOpportunities() {
    // Create the stream once and cache it for better performance
    _opportunitiesStream ??= _services.getOpportunities();
    return _opportunitiesStream!;
  }
  
  // Cache of the opportunities stream to avoid recreating it
  Stream<QuerySnapshot>? _opportunitiesStream;
  
  // Force refresh opportunities
  void refreshOpportunities() {
    try {
      // Clear cache to force a new stream
      _opportunitiesStream = null;
      // Create a new stream immediately to ensure fresh data
      _opportunitiesStream = _services.getOpportunities();
      // Notify listeners to rebuild the UI
      notifyListeners();
    } catch (e) {
      print("Error refreshing opportunities: $e");
    }
  }

  // APPLICANTS
  Stream<QuerySnapshot> getApplicants(String uid) {
    return _services.getApplicants(uid);
  }
}