import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import 'daos/product_dao.dart';
import 'daos/product_price_dao.dart';
import 'tables/product_prices.dart';
import 'tables/products.dart';

part 'database.g.dart';

@DriftDatabase(
  tables: [Products, ProductPrices],
  daos: [ProductDao, ProductPriceDao]
)
class Database extends _$Database {
  Database() : super(_openConnection());

  // Constructor for Test
  Database.test() : super(NativeDatabase.memory());

  @override
  int get schemaVersion => 1;

}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'prices.db'));
    return NativeDatabase(file);
  });
}
