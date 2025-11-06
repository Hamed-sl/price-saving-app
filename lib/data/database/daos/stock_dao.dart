import 'package:drift/drift.dart';
import '../database.dart';
import '../tables/stocks.dart';

// part 'stock_dao.g.dart';
//
// @DriftAccessor(tables: [Stocks])
// class StockDao extends DatabaseAccessor<Database> with _$StockDaoMixin {
//   StockDao(super.db);
//
//   Future<List<Stock>> getAllStocks() => select(stocks).get();
//
//   Stream<List<Stock>> watchAllStocks() => select(stocks).watch();
//
//   Future<int> insertStock(StocksCompanion stock) =>
//       into(stocks).insert(stock);
//
//   Future<bool> updateStock(Stock stock) =>
//       update(stocks).replace(stock);
//
//   Future<int> deleteStock(int id) =>
//       (delete(stocks)..where((tbl) => tbl.id.equals(id))).go();
// }
