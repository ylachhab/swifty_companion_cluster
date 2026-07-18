import 'package:flutter/material.dart';
import 'package:swifty_companion_cluster/models/user.dart';

class ProfileScreen extends StatelessWidget {
  final User user;

  const ProfileScreen({
    super.key,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(user.login),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Login: ${user.login}', style: TextStyle(fontSize: 18)),
            SizedBox(height: 8),
            Text('Full Name: ${user.fullName}',
                style: TextStyle(fontSize: 18)),
            SizedBox(height: 8),
            Text('Email: ${user.email}', style: TextStyle(fontSize: 18)),
            Image(image: NetworkImage(user.imageUrl)),
            SizedBox(height: 8),
            Text('Phone: ${user.phone ?? 'N/A'}', style: TextStyle(fontSize: 18)),
            // Add more fields as necessary
          ],
        ),
      ),
    );
  }
}
