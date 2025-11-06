import 'package:flutter_test/flutter_test.dart';
import 'package:prices/data/database/daos/product_dao.dart';
import 'package:prices/data/database/database.dart';

void main() {
  late Database db;
  late ProductDao productDao;

  setUp(() {
    db = Database.test();
    productDao = ProductDao(db);
  });

  tearDown(() async {
    await db.close();
  });

  group('ProductDao Tests', () {
    test('insertProduct inserts correctly and returns id', () async {
      final product = ProductsCompanion.insert(
        name: 'Test Product',
      );

      final id = await productDao.insertProduct(product);
      expect(id, isNonZero);
    });

    test('getAllProducts returns inserted products', () async {
      final product = ProductsCompanion.insert(
        name: 'Test Product',
      );
      await productDao.insertProduct(product);

      final all = await productDao.getAllProducts();

      expect(all.length, equals(1));
      expect(all.first.name, 'Test Product');
    });

    test('deleteProduct removes item', () async {
      final product = ProductsCompanion.insert(
        name: 'To be deleted',
      );
      final id = await productDao.insertProduct(product);

      final result = await productDao.deleteProduct(id);
      expect(result, equals(1));

      final all = await productDao.getAllProducts();
      expect(all, isEmpty);
    });
  });
}