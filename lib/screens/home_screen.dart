import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../models/item_model.dart';
import '../services/firestore_service.dart';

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

  // Logged-in user ka naam aur email Firestore se dikhata hai
  Widget _buildProfileCard(AuthService authService) {
    final user = authService.currentUser;
    if (user == null) return const SizedBox();

    return StreamBuilder<UserModel?>(
      stream: authService.profileStream(user.uid),
      builder: (context, snapshot) {
        final profile = snapshot.data;
        return Card(
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: Text(profile?.name ?? 'Student'),
            subtitle: Text(profile?.email ?? user.email ?? ''),
            trailing: Text(profile?.role ?? ''),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Lost & Found'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () => authService.logout(),
          ),
        ],
      ),
            floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final user = authService.currentUser;
          if (user == null) return;
          try {
            await FirestoreService().addItem(
              ItemModel(
                id: '',
                title: 'Test Wallet',
                category: 'Wallet',
                color: 'Black',
                location: 'Library',
                description: 'Temporary test item',
                type: 'lost',
                status: 'active',
                userId: user.uid,
                createdAt: DateTime.now(),
              ),
            );
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Test item saved!')),
              );
            }
          } catch (e) {
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Error: $e')),
              );
            }
          }
        },
        child: const Icon(Icons.add),
      ),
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
            const SizedBox(height: 12),
            _buildProfileCard(authService),
            const SizedBox(height: 12),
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