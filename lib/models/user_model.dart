class UserModel {
  final String uid; // Unique ID from Firebase Auth
  final String email; // User's email
  final String? displayName; // Optional display name
  final DateTime? createdAt; // Timestamp when the user was created

  UserModel({
    required this.uid,
    required this.email,
    this.displayName,
    this.createdAt,
  });

  // Convert a UserModel object to a Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'displayName': displayName,
      'createdAt': createdAt ?? DateTime.now(),
    };
  }

  // Create a UserModel object from a Firestore document
  factory UserModel.fromMap(Map<String, dynamic> data) {
    return UserModel(
      uid: data['uid'],
      email: data['email'],
      displayName: data['displayName'],
      createdAt: data['createdAt']?.toDate(),
    );
  }
}