import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:swifty_companion_cluster/services/auth_service.dart';
import 'package:swifty_companion_cluster/screens/search_screen.dart';

import 'dart:convert';
import 'package:http/http.dart' as http;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  runApp(const MaterialApp(home: SearchPage()));
  // runApp(const MaterialApp(home: GetUsers()));
}

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Color(0xFF292D39),
      appBar: AppBar(
        title: const Text(
          'Search Page',
          style: TextStyle(color: Colors.black),
        ),
        // backgroundColor: Color(0xFF292D39),
      ),
      body: const SearchExample(),
    );
  }
}

class GetUsers extends StatefulWidget {
  const GetUsers({super.key});

  @override
  State<GetUsers> createState() => _GetUsersState();
}

class _GetUsersState extends State<GetUsers> {
  final authService = AuthService();
  bool isLoading = false;
  Map<String, dynamic>? userData; // holds the fetched user

  Future<void> fetchUser(String login) async {
    setState(() => isLoading = true);

    try {
      final token = await authService.getValidToken();

      final response = await http.get(
        Uri.parse('https://api.intra.42.fr/v2/users/$login'),
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        // print(data);
        setState(() => userData = data); // store it in state
      } else {
        print('Error ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      print('Exception: $e');
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Test Fetch User')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isLoading)
              const CircularProgressIndicator()
            else
              ElevatedButton(
                onPressed: () => fetchUser('ylachhab'),
                child: const Text('Fetch User'),
              ),
            if (userData != null) ...[
              const SizedBox(height: 20),
              Text('Login: ${userData!['login']}'),
              Text('Email: ${userData!['email']}'),
            ],
          ],
        ),
      ),
    );
  }
}
