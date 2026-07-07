import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:neighbornet/models/user_model.dart';
import '../models/issue_model.dart';

class DatabaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> reportIssue(Issue issue) async {
    await _firestore.collection('issues').add({
      'title': issue.title,
      'description': issue.description,
      'category': issue.category,
      'timestamp': Timestamp.now(),
      'location': issue.location,
    });
  }
  Future<void> saveUser(UserModel user) async {
    await _firestore.collection('users').doc(user.uid).set(user.toMap());
  }

  Stream<QuerySnapshot> get issuesStream {
    return _firestore.collection('issues').snapshots();
  }
}