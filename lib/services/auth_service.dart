import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthService {
  static const _storage = FlutterSecureStorage();
  static const _tokenKey = 'access_token';
  static const _expiryKey = 'token_expiry';

  Future<String> getValidToken() async {
    final token = await _storage.read(key: _tokenKey);
    final expiryDate = await _storage.read(key: _expiryKey);

    if (token != null && expiryDate != null) {
      final expiry = DateTime.parse(expiryDate);
      if (DateTime.now().isBefore(expiry)) {
        return token; // still valid, reuse it
      }
    }

    // No valid cached token, request a new one
    return await _fetchNewToken();
  }

  Future<String> _fetchNewToken() async {
    final clientId = dotenv.env['CLIENT_ID']!;
    final clientSecret = dotenv.env['CLIENT_SECRET']!;

    final response = await http.post(
      Uri.parse('https://api.intra.42.fr/oauth/token'),
      headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      body: {
        'grant_type': 'client_credentials',
        'client_id': clientId,
        'client_secret': clientSecret,
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final token = data['access_token'] as String;
      final expiresIn = data['expires_in'] as int;

      final expiry = DateTime.now().add(Duration(seconds: expiresIn));
      await _storage.write(key: _tokenKey, value: token);
      await _storage.write(key: _expiryKey, value: expiry.toIso8601String());

      return token;
    } else {
      throw Exception('Failed to get token: ${response.statusCode} ${response.body}');
    }
  }
}