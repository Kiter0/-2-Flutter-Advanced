import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class UsersResult {
  final List<User> users;
  final bool isFromCache;

  UsersResult({required this.users, this.isFromCache = false});
}

class UsersRepository {
  static const String _cacheKey = 'cached_users_json';
  static final Uri _url = Uri.https('jsonplaceholder.typicode.com', '/users');

  final http.Client client;

  UsersRepository({http.Client? client}) : client = client ?? http.Client();

  Future<UsersResult> fetchUsers() async {
    try {
      final response = await client
          .get(_url)
          .timeout(const Duration(seconds: 5));

      if (response.statusCode != 200) {
        throw Exception('Помилка сервера: код ${response.statusCode}');
      }

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_cacheKey, response.body);

      final List<dynamic> decoded = jsonDecode(response.body) as List<dynamic>;
      final users = decoded
          .map((e) => User.fromJson(e as Map<String, dynamic>))
          .toList();

      return UsersResult(users: users, isFromCache: false);
    } catch (e) {
      // Якщо мережа недоступна або сталася помилка — пробуємо взяти з кешу
      final cached = await _loadFromCache();
      if (cached != null) {
        return UsersResult(users: cached, isFromCache: true);
      }
      rethrow;
    }
  }

  Future<List<User>?> _loadFromCache() async {
    final prefs = await SharedPreferences.getInstance();
    final cachedJson = prefs.getString(_cacheKey);
    if (cachedJson == null || cachedJson.isEmpty) return null;

    try {
      final List<dynamic> decoded = jsonDecode(cachedJson) as List<dynamic>;
      return decoded
          .map((e) => User.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return null;
    }
  }
}