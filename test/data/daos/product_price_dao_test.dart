import 'package:drift/drift.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prices/data/database/daos/product_price_dao.dart';
import 'package:prices/data/database/database.dart';

void main() {
  late Database db;
  late ProductPriceDao productPriceDao;

  setUp(() {
    db = Database.test();
    productPriceDao = ProductPriceDao(db);
  });

  tearDown(() async {
    await db.close();
  });

  group('ProductPriceDao Tests', () {
    test('insertProductPrice inserts correctly and returns id', () async {
      final price = ProductPricesCompanion.insert(
        productId: 1,
        sellPrice1: Value(1000),
        sellPrice2: Value(1100),
        sellPrice3: Value(1200),
        buyPrice: Value(800),
        consumerPrice: Value(1300),
        // stockId: Value(1),
      );

      final id = await productPriceDao.insertPrice(price);
      expect(id, isNonZero);
    });

    test('getAllProductPrices returns inserted prices', () async {
      final price = ProductPricesCompanion.insert(
        productId: 1,
        sellPrice1: Value(1000),
        sellPrice2: Value(1100),
        sellPrice3: Value(1200),
        buyPrice: Value(800),
        consumerPrice: Value(1300),
        // stockId: Value(1),
      );

      await productPriceDao.insertPrice(price);
      final all = await productPriceDao.getAllPrices();

      expect(all.length, equals(1));
      expect(all.first.sellPrice1, equals(1000));
    });

    test('deleteProductPrice removes item', () async {
      final price = ProductPricesCompanion.insert(
        productId: 1,
        sellPrice1: Value(1000),
        sellPrice2: Value(1100),
        sellPrice3: Value(1200),
        buyPrice: Value(800),
        consumerPrice: Value(1300),
        // stockId: Value(1),
      );

      final id = await productPriceDao.insertPrice(price);
      final deletedCount = await productPriceDao.deletePrice(id);

      expect(deletedCount, equals(1));

      final all = await productPriceDao.getAllPrices();
      expect(all, isEmpty);
    });
  });
}
