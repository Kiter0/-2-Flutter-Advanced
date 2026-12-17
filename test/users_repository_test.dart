import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:module_control_2/services/users_repository.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('fetchUsers успішно повертає список користувачів при статусі 200', () async {
    final mockResponse = jsonEncode([
      {
        'id': 1,
        'name': 'Leanne Graham',
        'email': 'leanne@example.com',
        'address': {
          'street': 'Kulas Light',
          'city': 'Gwenborough',
          'zipcode': '92998-3874',
        },
      }
    ]);

    final mockClient = MockClient((request) async {
      return http.Response(mockResponse, 200);
    });

    final repo = UsersRepository(client: mockClient);
    final result = await repo.fetchUsers();

    expect(result.isFromCache, isFalse);
    expect(result.users.length, 1);
    expect(result.users.first.name, 'Leanne Graham');
    expect(result.users.first.address.city, 'Gwenborough');
  });

  test('fetchUsers кидає виняток при статусі 500, якщо кеш порожній', () async {
    final mockClient = MockClient((request) async {
      return http.Response('Internal Server Error', 500);
    });

    final repo = UsersRepository(client: mockClient);

    expect(() => repo.fetchUsers(), throwsException);
  });
}