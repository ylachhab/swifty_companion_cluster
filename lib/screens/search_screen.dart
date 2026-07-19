import 'package:flutter/material.dart';
import 'package:swifty_companion_cluster/models/user.dart';
import 'package:swifty_companion_cluster/screens/profile_screen.dart';
import 'package:swifty_companion_cluster/services/api_service.dart';

class SearchExample extends StatefulWidget {
  const SearchExample({super.key});

  @override
  State<SearchExample> createState() => _SearchExampleState();
}

class _SearchExampleState extends State<SearchExample> {
  final TextEditingController _searchController = TextEditingController();
  User? userData;

  bool isValideLogin(String login) {
    final validLogin = RegExp(r'^[a-zA-Z0-9_-]+$');
    return validLogin.hasMatch(login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Search Page',
          style: TextStyle(color: Colors.black),
        ),
        // title: Image.asset(
        //   'assets/images/logo.png',
        //   fit: BoxFit.contain,
        //   height: 50,
        // ),
        // backgroundColor: Color(0xFF292D39),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: "Search user...",
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.arrow_forward),
                  onPressed: () {
                    // final login = _searchController.text.trim();
                    // if (login.isNotEmpty) {
                    //   fetchUser(login)
                    //       .then((data) => setState(() => userData = data));
                    // }
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  userData = null; // Clear previous user data when typing
                });
              },
              onSubmitted: (login) async {
                if (login.trim().isEmpty) return;
                if (!isValideLogin(login)) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Invalid login format'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                  return;
                }
                final token = await getValidToken();
                final data = await fetchUser(login, token);
                if (data == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('User not found'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                  return;
                }
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProfileScreen(user: data),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
