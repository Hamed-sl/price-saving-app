import 'package:flutter_test/flutter_test.dart';
import 'package:prices/domain/models/product_price_model.dart';

void main() {
  group('ProductPriceModel', () {
    test('fromJson creates correct ProductPriceModel', () {
      final json = {
        'id': 1,
        'productId': 11,
        'sellPrice1': 1000,
        'descSell1': 'sell 1',
        'sellPrice2': 2000,
        'sellPrice3': 3000,
        'buyPrice': 800,
        'descBuy': 'buy 1',
        'consumerPrice': 1200,
        'createdAt': '2025-07-14T12:00:00.000',
        'updatedAt': null,
      };

      final model = ProductPriceModel.fromJson(json);

      expect(model.id, 1);
      expect(model.productId, 11);
      expect(model.sellPrice1, 1000);
      expect(model.descSell1, 'sell 1');
      expect(model.createdAt, isA<DateTime>());
      expect(model.updatedAt, isNull);
    });

    test('toJson returns correct map', () {
      final model = ProductPriceModel(
        id: 1,
        productId: 11,
        sellPrice1: 1000,
        descSell1: 'sell 1',
        sellPrice2: 2000,
        sellPrice3: 3000,
        buyPrice: 800,
        descBuy: 'buy 2',
        consumerPrice: 1200,
        createdAt: DateTime.parse('2024-07-14T12:00:00.000'),
        updatedAt: null,
      );

      final json = model.toJson();

      expect(json['id'], 1);
      expect(json['productId'], 11);
      expect(json['descSell1'], 'sell 1');
      expect(json['createdAt'], '2024-07-14T12:00:00.000');
      expect(json['updatedAt'], isNull);
    });
  });
}
