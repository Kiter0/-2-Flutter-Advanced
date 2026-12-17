import 'package:flutter_test/flutter_test.dart';
import 'package:module_control_2/logic/cart.dart';

void main() {
  group('Cart unit tests', () {
    late Cart cart;

    setUp(() {
      cart = Cart();
    });

    test('початкова кількість товарів дорівнює 0', () {
      expect(cart.count, 0);
    });

    test('add додає товар і збільшує загальну кількість', () {
      cart.add('apple', 2);
      cart.add('banana');
      expect(cart.count, 3);
    });

    test('remove видаляє товар з кошика', () {
      cart.add('apple', 2);
      cart.add('banana', 3);
      cart.remove('apple');
      expect(cart.count, 3);
    });

    test('add кидає ArgumentError при qty <= 0', () {
      expect(() => cart.add('apple', 0), throwsA(isA<ArgumentError>()));
      expect(() => cart.add('apple', -5), throwsA(isA<ArgumentError>()));
    });
  });
}