import 'package:flutter/material.dart';
import 'package:swifty_companion_cluster/models/user.dart';
import 'package:swifty_companion_cluster/screens/profile_screen.dart';
import 'package:swifty_companion_cluster/services/api_service.dart';
import 'package:google_fonts/google_fonts.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  String _login = '';
  List<String> recentSearches = [];
  User? userData;
  bool _isLoading = false;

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
    if (login.trim().isEmpty || _isLoading) return;

    if (!isValideLogin(login)) {
      showErrorToast(
        context,
        title: 'Invalid login',
        message: 'Logins can only contain letters, numbers, "-" and "_".',
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });
    login = login.trim().toLowerCase();
    
    try {

      final token = await getValidToken();
      final data = await fetchUser(login, token);

      // Safety check: Don't update state or push screens if the widget was unmounted
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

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

      _searchController.clear();

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProfileScreen(user: data),
      ),
    );
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      showErrorToast(
        context,
        title: 'Error',
        message: 'An error occurred while searching for the user.',
      );
      return;
    }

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
        padding: EdgeInsets.zero,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        content: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1420),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFFE0777A).withValues(alpha: 0.4),
                  width: 1,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(
                      color: Color(0xFF4A2226),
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
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          title,
                          style: GoogleFonts.inter(
                            color: const Color(0xFFF8FAFC),
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          message,
                          style: GoogleFonts.inter(
                            color: const Color(0xFF94A3B8),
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
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: Row(
          spacing: 10,
          children: [
            Image.asset(
              'assets/images/logo.png',
              fit: BoxFit.contain,
              height: 50,
            ),
            Expanded(
              child: Text(
                'Swifty Companion',
                style: GoogleFonts.inter(
                  color: const Color(0xFF48DADC),
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF0F172A),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Search a',
                      style: GoogleFonts.inter(
                        color: const Color(0xFFF8FAFC),
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '42 Student',
                      style: GoogleFonts.inter(
                        color: const Color(0xFF00BABC),
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(top: 8, bottom: 20),
                      child: Text(
                        'Find any student across the 42 Network and explore their journey.',
                        style: GoogleFonts.inter(
                          color: const Color(0xFF94A3B8),
                          fontSize: 15,
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        boxShadow: _focusNode.hasFocus
                            ? [
                                const BoxShadow(
                                  color: Color(0x2600BABC),
                                  blurRadius: 0,
                                  spreadRadius: 3,
                                  offset: Offset.zero,
                                ),
                              ]
                            : [],
                      ),
                      child: TextField(
                        focusNode: _focusNode,
                        controller: _searchController,
                        style:
                            GoogleFonts.inter(color: const Color(0xFFF8FAFC)),
                        cursorColor: const Color(0xFF48DADC),
                        decoration: InputDecoration(
                          hintText: "Enter login…",
                          hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                          fillColor: const Color(0xFF1E293B),
                          filled: true,
                          prefixIcon: const Icon(Icons.search,
                              color: Color(0xFF94A3B8)),
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                                color: Colors.grey, width: 0.1),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                                color: Color(0xFF48DADC), width: 1),
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                        onChanged: (value) {
                          setState(() {
                            userData = null;
                            _login = value;
                          });
                        },
                        onSubmitted: _searchUser,
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(top: 15),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF00BABC).withValues(alpha: 0.4),
                            blurRadius: 10,
                            spreadRadius: 1,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed:
                            _isLoading ? null : () => _searchUser(_login),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00BABC),
                          foregroundColor: Colors.black,
                          disabledBackgroundColor:
                              const Color(0xFF00BABC).withValues(alpha: 0.6),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100),
                          ),
                          elevation: 0,
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.black,
                                  strokeWidth: 2,
                                ),
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Search',
                                    style: GoogleFonts.inter(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Icon(Icons.arrow_forward, size: 20),
                                ],
                              ),
                      ),
                    ),
                    if (recentSearches.isNotEmpty) ...[
                      Container(
                        margin: const EdgeInsets.only(top: 20),
                        child: Row(
                          children: [
                            const Icon(Icons.access_time,
                                color: Color(0xFF94A3B8), size: 18),
                            const SizedBox(width: 4),
                            Text(
                              'RECENT',
                              style: GoogleFonts.inter(
                                color: const Color(0xFF94A3B8),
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
                          children: recentSearches.map((search) {
                            return InkWell(
                              onTap: () => _searchUser(search),
                              borderRadius: BorderRadius.circular(28),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 8),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1E293B),
                                  border: Border.all(
                                    color: const Color(0xFF94A3B8)
                                        .withValues(alpha: 0.4),
                                    width: 0.5,
                                  ),
                                  borderRadius: BorderRadius.circular(28),
                                ),
                                child: Text(
                                  search,
                                  style: GoogleFonts.inter(
                                    color: const Color(0xFFF8FAFC),
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
