import 'package:flutter_test/flutter_test.dart';
import 'package:auctioneer/models/user.dart';
import 'package:auctioneer/models/bid.dart';
import 'package:auctioneer/models/category.dart';
import 'package:auctioneer/models/order.dart';

void main() {
  group('User Model', () {
    test('should create user from JSON', () {
      final json = {
        'id': '1',
        'name': 'Test User',
        'email': 'test@example.com',
        'phone': '1234567890',
        'photoUrl': 'https://example.com/image.jpg',
        'createdAt': '2024-01-01T00:00:00.000Z',
      };

      final user = User.fromJson(json);

      expect(user.id, '1');
      expect(user.name, 'Test User');
      expect(user.email, 'test@example.com');
    });

    test('should convert user to JSON', () {
      final user = User(
        id: '1',
        name: 'Test User',
        email: 'test@example.com',
        phone: '1234567890',
        photoUrl: 'https://example.com/image.jpg',
        createdAt: DateTime.parse('2024-01-01T00:00:00.000Z'),
      );

      final json = user.toJson();

      expect(json['id'], '1');
      expect(json['name'], 'Test User');
      expect(json['email'], 'test@example.com');
    });
  });

  group('Category Model', () {
    test('should create category', () {
      final category = Category(id: '1', name: 'Electronics');

      expect(category.id, '1');
      expect(category.name, 'Electronics');
    });
  });

  group('Bid Model', () {
    test('should create bid from JSON', () {
      final json = {
        'id': '1',
        'auctionId': 'a1',
        'bidderId': 'u1',
        'bidderName': 'John Doe',
        'amount': 1000.0,
        'createdAt': '2024-01-01T00:00:00.000Z',
      };

      final bid = Bid.fromJson(json);

      expect(bid.id, '1');
      expect(bid.auctionId, 'a1');
      expect(bid.amount, 1000.0);
    });
  });

  group('Order Model', () {
    test('should create order from JSON', () {
      final json = {
        'id': '1',
        'auctionId': 'a1',
        'buyerId': 'u1',
        'sellerId': 'u2',
        'amount': 5000.0,
        'status': 'completed',
        'createdAt': '2024-01-01T00:00:00.000Z',
      };

      final order = Order.fromJson(json);

      expect(order.id, '1');
      expect(order.amount, 5000.0);
      expect(order.status, 'completed');
    });

    test('should convert order to JSON', () {
      final order = Order(
        id: '1',
        auctionId: 'a1',
        buyerId: 'u1',
        sellerId: 'u2',
        amount: 5000.0,
        status: 'completed',
        createdAt: DateTime.parse('2024-01-01T00:00:00.000Z'),
      );

      final json = order.toJson();

      expect(json['id'], '1');
      expect(json['amount'], 5000.0);
      expect(json['status'], 'completed');
    });
  });
}
