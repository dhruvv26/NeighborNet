import 'package:cloud_firestore/cloud_firestore.dart';

class Issue {
  final String id;
  final String title;
  final String description;
  final String category;
  final DateTime timestamp;
  final GeoPoint location;

  Issue({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.timestamp,
    required this.location,
  });
}