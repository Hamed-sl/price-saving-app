import 'package:drift/drift.dart';

import '../../../domain/models/product_with_price.dart';
import '../database.dart';
import '../tables/product_prices.dart';
import '../tables/products.dart';

part 'product_dao.g.dart';

@DriftAccessor(tables: [Products, ProductPrices])
class ProductDao extends DatabaseAccessor<Database> with _$ProductDaoMixin {
  ProductDao(super.db);

  Future<List<Product>> getAllProducts() => select(products).get();

  Stream<List<Product>> watchAllProducts() => select(products).watch();

  Future<List<ProductWithPrice>> getAllProductsWithPrice() async {
    final latestPriceQuery =
        selectOnly(productPrices)
          ..addColumns([productPrices.id])
          ..where(productPrices.productId.equalsExp(products.id))
          ..orderBy([OrderingTerm(expression: productPrices.createdAt, mode: OrderingMode.desc)])
          ..limit(1);

    final query = (select(products)..orderBy([
      (t) => OrderingTerm(expression: t.name, mode: OrderingMode.desc),
    ])).join([leftOuterJoin(productPrices, productPrices.id.isInQuery(latestPriceQuery))]);

    final rows = await query.get();

    return rows.map((row) {
      final prod = row.readTable(products);
      final price = row.readTableOrNull(productPrices);
      return ProductWithPrice(prod, price);
    }).toList();
  }

  Future<int> insertProduct(ProductsCompanion product) => into(products).insert(product);

  Future<int> updateProduct(ProductsCompanion product) =>
      (update(products)..where((tbl) => tbl.id.equals(product.id.value))).write(product);

  Future<int> deleteProduct(int id) => (delete(products)..where((tbl) => tbl.id.equals(id))).go();

  Future<List<Product>> searchProducts(String query) {
    if (query.isEmpty) return getAllProducts();
    return (select(products)
          ..where((tbl) => tbl.name.like('%$query%'))
          ..orderBy([(t) => OrderingTerm(expression: t.name)]))
        .get();
  }

  Future<List<ProductWithPrice>> searchProductWithPrice(String queryText) async {
    if (queryText.trim().isEmpty) return getAllProductsWithPrice();

    final latestPriceQuery =
        selectOnly(productPrices)
          ..addColumns([productPrices.id])
          ..where(productPrices.productId.equalsExp(products.id))
          ..orderBy([OrderingTerm(expression: productPrices.createdAt, mode: OrderingMode.desc)])
          ..limit(1);

    final query =
        (select(
            products,
          )).join([leftOuterJoin(productPrices, productPrices.id.isInQuery(latestPriceQuery))])
          ..where(products.name.like('%$queryText%'))
          ..orderBy([OrderingTerm(expression: products.name, mode: OrderingMode.desc)]);

    final rows = await query.get();

    return rows.map((row) {
      return ProductWithPrice(row.readTable(products), row.readTableOrNull(productPrices));
    }).toList();
  }
}
