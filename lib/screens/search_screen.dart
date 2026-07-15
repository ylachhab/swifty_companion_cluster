import 'package:flutter/material.dart';

class SearchExample extends StatefulWidget {
  const SearchExample({super.key});

  @override
  State<SearchExample> createState() => _SearchExampleState();
}

class _SearchExampleState extends State<SearchExample> {
  final TextEditingController _searchController = TextEditingController();

  String searchQuery = "";

  final List<String> users = [
    "Alice",
    "Bob",
    "Charlie",
    "David",
    "Emma",
    "John",
    "Michael",
    "Sarah",
  ];

  @override
  Widget build(BuildContext context) {
    final filteredUsers = users.where((user) {
      return user.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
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
                    print(_searchController.text);
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
            // const SizedBox(height: 15),
            // Expanded(
            //   child: ListView.builder(
            //     itemCount: filteredUsers.length,
            //     itemBuilder: (context, index) {
            //       return ListTile(
            //         title: Text(filteredUsers[index]),
            //       );
            //     },
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
