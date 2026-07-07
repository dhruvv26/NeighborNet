// screens/report_issue_screen.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:neighbornet/models/issue_model.dart';
import 'package:provider/provider.dart';
import '../services/database_service.dart';

class ReportIssueScreen extends StatefulWidget {
  const ReportIssueScreen({super.key});

  @override
  _ReportIssueScreenState createState() => _ReportIssueScreenState();
}

class _ReportIssueScreenState extends State<ReportIssueScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();

  String _selectedCategory = 'Public Safety';

  LatLng? _location;

  Future<void> _getLocation() async {
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      _location = LatLng(position.latitude, position.longitude);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Report Issue'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Issue Title',
              ),
            ),
            TextField(
              controller: _descController,
              decoration: const InputDecoration(
                labelText: 'Description',
              ),
            ),
            DropdownButton<String>(
              value: _selectedCategory,
              items: const [
                DropdownMenuItem(
                  value: 'Public Safety',
                  child: Text('Public Safety'),
                ),
                DropdownMenuItem(
                  value: 'Sustainability',
                  child: Text('Sustainability'),
                ),
                DropdownMenuItem(
                  value: 'Healthcare',
                  child: Text('Healthcare'),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedCategory = value!;
                });
              },
            ),
            ElevatedButton(
              onPressed: _getLocation,
              child: const Text('Get Current Location'),
            ),
            if (_location != null)
              Text(
                'Location: ${_location!.latitude}, ${_location!.longitude}',
              ),
            ElevatedButton(
              onPressed: () {
                if (_location == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please select a location.'),
                    ),
                  );
                  return;
                }

                if (_titleController.text.isEmpty ||
                    _descController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please fill all fields.'),
                    ),
                  );
                  return;
                }

                Provider.of<DatabaseService>(
                  context,
                  listen: false,
                ).reportIssue(
                  Issue(
                    id: '',
                    title: _titleController.text,
                    description: _descController.text,
                    category: _selectedCategory,
                    timestamp: DateTime.now(),
                    location: GeoPoint(
                      _location!.latitude,
                      _location!.longitude,
                    ),
                  ),
                );

                Navigator.pop(context);
              },
              child: const Text('Submit Report'),
            ),
          ],
        ),
      ),
    );
  }
}