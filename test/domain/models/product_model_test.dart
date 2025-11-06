import 'package:flutter_test/flutter_test.dart';
import 'package:prices/domain/models/product_model.dart';

void main() {
  group('ProductModel', () {
    test('fromJson creates correct ProductModel', () {
      final json = {
        'id': 1,
        'name': 'Test Product',
        'series': 'S1',
        'picture': 'pic.png',
        'description': 'sample product',
        'createdAt': '2025-07-14T12:00:00.000',
        'updatedAt': null,
      };

      final product = ProductModel.fromJson(json);

      expect(product.id, 1);
      expect(product.name, 'Test Product');
      expect(product.createdAt, isA<DateTime>());
      expect(product.updatedAt, isNull);
    });

    test('toJson returns correct map', () {
      final product = ProductModel(
        id: 1,
        name: 'Test Product',
        series: 'S1',
        picture: 'pic.png',
        description: 'sample product',
        createdAt: DateTime.parse('2025-07-14T12:00:00.000'),
        updatedAt: null,
      );

      final json = product.toJson();

      expect(json['id'], 1);
      expect(json['name'], 'Test Product');
      expect(json['hasSubunit'], true);
      expect(json['conversionFactor'], 100);
      expect(json['createdAt'], '2025-07-14T12:00:00.000');
      expect(json['updatedAt'], isNull);
    });
  });
}
