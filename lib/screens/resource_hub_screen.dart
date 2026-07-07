import 'package:flutter/material.dart';

class ResourceHubScreen extends StatelessWidget {
  const ResourceHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resource Hub'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildCategoryCard(
            context,
            title: 'Education',
            icon: Icons.school,
            description: 'Learn about sustainability, health tips, and civic rights.',
            onTap: () {
              // Navigate to education resources
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const EducationResourcesScreen(),
                ),
              );
            },
          ),
          _buildCategoryCard(
            context,
            title: 'Legal',
            icon: Icons.gavel,
            description: 'Understand your legal rights and how to escalate issues.',
            onTap: () {
              // Navigate to legal resources
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const LegalResourcesScreen(),
                ),
              );
            },
          ),
          _buildCategoryCard(
            context,
            title: 'Healthcare',
            icon: Icons.medical_services,
            description: 'Find local health services and emergency contacts.',
            onTap: () {
              // Navigate to healthcare resources
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HealthcareResourcesScreen(),
                ),
              );
            },
          ),
          _buildCategoryCard(
            context,
            title: 'Sustainability',
            icon: Icons.eco,
            description: 'Discover eco-friendly businesses and recycling centers.',
            onTap: () {
              // Navigate to sustainability resources
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SustainabilityResourcesScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required String description,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4.0,
      margin: const EdgeInsets.only(bottom: 16.0),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Icon(icon, size: 40.0, color: Theme.of(context).primaryColor),
              const SizedBox(width: 16.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8.0),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 14.0,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 20.0),
            ],
          ),
        ),
      ),
    );
  }
}

// Placeholder screens for each category
class EducationResourcesScreen extends StatelessWidget {
  const EducationResourcesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Education Resources')),
      body: const Center(child: Text('Education resources will be displayed here.')),
    );
  }
}

class LegalResourcesScreen extends StatelessWidget {
  const LegalResourcesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Legal Resources')),
      body: const Center(child: Text('Legal resources will be displayed here.')),
    );
  }
}

class HealthcareResourcesScreen extends StatelessWidget {
  const HealthcareResourcesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Healthcare Resources')),
      body: const Center(child: Text('Healthcare resources will be displayed here.')),
    );
  }
}

class SustainabilityResourcesScreen extends StatelessWidget {
  const SustainabilityResourcesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sustainability Resources')),
      body: const Center(child: Text('Sustainability resources will be displayed here.')),
    );
  }
}