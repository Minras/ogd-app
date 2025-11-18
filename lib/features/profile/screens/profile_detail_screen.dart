import 'package:flutter/material.dart';

class ProfileDetailScreen extends StatelessWidget {
  final String userId;

  const ProfileDetailScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: const Center(
        child: Text('Profile detail screen - Coming soon'),
      ),
    );
  }
}
