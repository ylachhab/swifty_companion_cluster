import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:swifty_companion_cluster/models/user.dart';

const storage = FlutterSecureStorage();

Future<String> getValidToken() async {
  final token = await storage.read(key: "access_token");
  final expiryDate = await storage.read(key: 'token_expiry');

  if (token != null && expiryDate != null) {
    final expiry = DateTime.parse(expiryDate);
    if (DateTime.now().isBefore(expiry)) {
      return token; // still valid, reuse it
    }
  }

  // No valid cached token, request a new one
  return await fetchNewToken();
}

Future<String> fetchNewToken() async {
  print('Requesting new token...');
  final response = await http.post(
    Uri.parse('https://api.intra.42.fr/oauth/token'),
    headers: {'Content-Type': 'application/x-www-form-urlencoded'},
    body: {
      'grant_type': 'client_credentials',
      'client_id': dotenv.env['CLIENT_ID'],
      'client_secret': dotenv.env['CLIENT_SECRET'],
    },
  );

  if (response.statusCode != 200) {
    throw Exception(
        'Failed to get token: ${response.statusCode} ${response.body}');
  }

  final data = jsonDecode(response.body);
  final token = data['access_token'] as String;
  final expiresIn = data['expires_in'] as int;
  final expiry = DateTime.now().add(Duration(seconds: expiresIn));

  await storage.write(key: 'access_token', value: token);
  await storage.write(key: 'token_expiry', value: expiry.toIso8601String());

  return token;
}

Future<User?> fetchUser(String login, String token) async {
  try {
    final response = await http.get(
      Uri.parse('https://api.intra.42.fr/v2/users/$login'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return User.fromJson(data);
    } else {
      print('Error ${response.statusCode}: ${response.body}');
      return null;
    }
  } catch (e) {
    print('Exception: $e');
    return null;
  }
}
