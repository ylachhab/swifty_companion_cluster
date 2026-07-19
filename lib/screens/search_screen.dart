import 'package:flutter/material.dart';
import 'package:swifty_companion_cluster/models/user.dart';
import 'package:swifty_companion_cluster/screens/profile_screen.dart';
import 'package:swifty_companion_cluster/services/api_service.dart';
import 'package:google_fonts/google_fonts.dart';

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  String _login = '';
  List<String> recentSearches = [];
  User? userData;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _searchController.dispose();
    super.dispose();
  }

  bool isValideLogin(String login) {
    final validLogin = RegExp(r'^[a-zA-Z0-9_-]+$');
    return validLogin.hasMatch(login);
  }

  void _searchUser(String login) async {
    if (login.trim().isEmpty) return;
    if (!isValideLogin(login)) {
      showErrorToast(
        context,
        title: 'Invalid login',
        message: 'Logins can only contain letters, numbers, "-" and "_".',
      );
      return;
    }
    login = login.trim().toLowerCase();
    final token = await getValidToken();
    final data = await fetchUser(login, token);
    if (data == null) {
      showErrorToast(
        context,
        title: 'User not found',
        message:
            "We couldn't find a 42 student with that login. Check the spelling and try again.",
      );
      return;
    }
    setState(() {
      recentSearches.remove(login);
      recentSearches.insert(0, login);
    });
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProfileScreen(user: data),
      ),
    );
  }

  void showErrorToast(
    BuildContext context, {
    required String title,
    required String message,
  }) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,
        elevation: 0,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        padding: EdgeInsets.zero,
        content: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1420), // dark plum background
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: const Color(0xFFE0777A).withOpacity(0.4),
              width: 1,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF4A2226),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.person_off_outlined,
                  color: Color(0xFFE0777A),
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.inter(
                        color: const Color(0xFFf8fafc),
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      message,
                      style: GoogleFonts.inter(
                        color: const Color(0xFF94a3b8),
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          spacing: 10,
          children: [
            Image.asset(
              'assets/images/logo.png',
              fit: BoxFit.contain,
              height: 50,
            ),
            Text(
              'Swifty Companion',
              style: GoogleFonts.inter(
                color: const Color(0xFF48DADC),
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF0F172A),
      ),
      body: Container(
        color: const Color(0xFF0F172A),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Search a',
                    style: GoogleFonts.inter(
                      color: const Color(0xFFf8fafc),
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '42 Student',
                    style: GoogleFonts.inter(
                      color: const Color(0xFF00babc),
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 8, bottom: 20),
                    child: Text(
                      'Find any student across the 42 Network and explore their journey.',
                      style: GoogleFonts.inter(
                        color: const Color(0xFF94a3b8),
                        fontSize: 15,
                      ),
                    ),
                  ),
                ],
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  boxShadow: _focusNode.hasFocus
                      ? [
                          BoxShadow(
                            color: const Color(0xFF48DADC).withOpacity(0.4),
                            blurRadius: 5,
                            spreadRadius: 1,
                          ),
                        ]
                      : [], // Empty list means no shadow when unfocused
                ),
                child: TextField(
                  focusNode: _focusNode, // Assign the FocusNode here
                  controller: _searchController,
                  style: GoogleFonts.inter(
                    color: const Color(0xFFf8fafc),
                  ),
                  cursorColor: const Color(0xFF48DADC),
                  decoration: InputDecoration(
                    hintText: "Enter login…",
                    hintStyle: const TextStyle(color: Color(0xFF94a3b8)),
                    fillColor: const Color(0xFF1E293B),
                    filled: true,
                    prefixIcon:
                        const Icon(Icons.search, color: Color(0xFF94a3b8)),
                    enabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        color: Colors.grey,
                        width: 0.1,
                      ),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        color: Color(0xFF48DADC),
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      userData = null;
                      _login = value;
                    });
                  },
                  onSubmitted: (login) async {
                    _searchUser(login);
                  },
                ),
              ),
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00BABC).withOpacity(0.4),
                      blurRadius: 10,
                      spreadRadius: 1,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: () {
                    _searchUser(_login);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00BABC),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                  child: Row(
                    spacing: 8,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Search',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.only(top: 20),
                child: Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      color: const Color(0xFF94a3b8),
                      size: 18,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'RECENT',
                      style: GoogleFonts.inter(
                        color: const Color(0xFF94a3b8),
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    )
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(top: 10),
                child: Wrap(
                  alignment: WrapAlignment.start,
                  spacing: 8,
                  runSpacing: 8,
                  // mainAxisAlignment: MainAxisAlignment.start,
                  children: recentSearches.map((search) {
                    return TextButton(
                        onPressed: () {
                          _searchUser(search);
                        },
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1e293b),
                            border: Border.all(
                              color: const Color.fromARGB(255, 148, 163, 184),
                              width: 0.5,
                            ),
                            borderRadius: BorderRadius.circular(28),
                          ),
                          child: Text(search,
                              style: GoogleFonts.inter(
                                  color: const Color(0xFFf8fafc),
                                  fontSize: 14)),
                        ));
                  }).toList(),
                ),
              )
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.center,
              //   children: [
              //     Text(
              //       'Powered by',
              //       style: GoogleFonts.inter(
              //         color: const Color(0xFF94a3b8),
              //         fontSize: 14,
              //       ),
              //     ),
              //     const SizedBox(width: 4),
              //     Image.asset(
              //       'assets/images/42_Logo.svg.webp',
              //       height: 20,
              //     ),
              //   ],
              // )
            ],
          ),
        ),
      ),
    );
  }
}
