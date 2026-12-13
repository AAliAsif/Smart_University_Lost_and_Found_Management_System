import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Ye function ek simple placeholder screen kholta hai.
  // Baad ke modules mein asli screens yahan connect hongi.
  void _openPlaceholder(BuildContext context, String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(title: Text(title)),
          body: Center(
            child: Text(
              '$title\n(Coming in a later module)',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Color color,
  }) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: () => _openPlaceholder(context, title),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: color),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Smart Lost & Found')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text('Report and recover items on campus.'),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  _buildCard(context,
                      icon: Icons.search_off,
                      title: 'Lost Items',
                      color: Colors.red),
                  _buildCard(context,
                      icon: Icons.check_circle_outline,
                      title: 'Found Items',
                      color: Colors.green),
                  _buildCard(context,
                      icon: Icons.compare_arrows,
                      title: 'Matches',
                      color: Colors.orange),
                  _buildCard(context,
                      icon: Icons.bar_chart,
                      title: 'Dashboard',
                      color: Colors.indigo),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}