// import 'package:drift/drift.dart';
//
// import 'products.dart';
// import 'warehouses.dart';
//
// class Stocks extends Table {
//   IntColumn get id => integer().autoIncrement()();
//   IntColumn get warehouseId => integer().references(Warehouses, #id)();
//   IntColumn get productId => integer().references(Products, #id)();
//   IntColumn get quantityMain => integer().withDefault(Constant(0))();
//   IntColumn get quantitySub => integer().withDefault(Constant(0))();
// }