import 'package:flutter_test/flutter_test.dart';
import 'package:prices/data/database/database.dart';
import 'package:prices/data/mappers/product_mapper.dart';
import 'package:prices/domain/models/product_model.dart';

void main() {
  group('Product Mapper Test', () {
    test('should map Product (Drift DB) to ProductModel (Freezed)', () {
      final product = Product(
        id: 1,
        name: 'Test Product',
        createdAt: DateTime(2024, 01, 01),
        updatedAt: DateTime(2024, 02, 01),
        series: 'S1',
        picture: 'pic.jpg',
        description: 'Desc',
      );

      final model = product.toModel();

      expect(model.id, 1);
      expect(model.name, 'Test Product');
    });

    test('should map ProductModel (Freezed) to ProductsCompanion (Drift DB)', () {
      final model = ProductModel(
        id: 1,
        name: 'Test Product',
        createdAt: DateTime(2024, 01, 01),
        updatedAt: DateTime(2024, 02, 01),
        series: 'S1',
        picture: 'pic.jpg',
        description: 'Desc',
      );

      final companion = model.toCompanion();

      expect(companion.name.value, 'Test Product');
    });
  });
}
