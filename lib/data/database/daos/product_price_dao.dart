import 'package:drift/drift.dart';
import '../database.dart';
import '../tables/product_prices.dart';
import '../tables/products.dart';

part 'product_price_dao.g.dart';

@DriftAccessor(tables: [ProductPrices , Products])
class ProductPriceDao extends DatabaseAccessor<Database> with _$ProductPriceDaoMixin {
  ProductPriceDao(super.db);

  Future<List<ProductPrice>> getAllPrices() =>
      (select(productPrices)
        ..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.asc)])).get();

  Stream<List<ProductPrice>> watchAllPrices() => select(productPrices).watch();

  Future<List<ProductPrice>> getProductPrices(int productId) =>
      (select(productPrices)
            ..where((tbl) => tbl.productId.equals(productId))
            ..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc)]))
          .get();

  Future<int> insertPrice(ProductPricesCompanion price) => into(productPrices).insert(price);

  Future<int> updatePrice(ProductPricesCompanion price) =>
      (update(productPrices)..where((tbl) => tbl.id.equals(price.id.value))).write(price);

  Future<int> deletePrice(int id) =>
      (delete(productPrices)..where((tbl) => tbl.id.equals(id))).go();
}
