import 'package:drift/drift.dart';

import 'products.dart';

class ProductPrices extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get productId => integer().references(Products, #id, onDelete: KeyAction.cascade)();
  // IntColumn get stockId => integer().nullable().references(Stocks, #id)();

  IntColumn get sellPrice1 => integer().nullable()();
  TextColumn get descSell1 => text().nullable()();
  IntColumn get sellPrice2 => integer().nullable()();
  // TextColumn get descSell2 => text().nullable()();
  IntColumn get sellPrice3 => integer().nullable()();
  // TextColumn get descSell3 => text().nullable()();

  IntColumn get buyPrice => integer().nullable()();
  TextColumn get descBuy => text().nullable()();
  IntColumn get consumerPrice => integer().nullable()();
  // TextColumn get descConsumer => text().nullable()();

  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
}