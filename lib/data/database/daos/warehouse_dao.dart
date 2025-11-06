// import 'package:drift/drift.dart';
// import '../database.dart';
// import '../tables/warehouses.dart';
//
// part 'warehouse_dao.g.dart';
//
// @DriftAccessor(tables: [Warehouses])
// class WarehouseDao extends DatabaseAccessor<Database> with _$WarehouseDaoMixin {
//   WarehouseDao(super.db);
//
//   Future<List<Warehouse>> getAllWarehouses() => select(warehouses).get();
//
//   Stream<List<Warehouse>> watchAllWarehouses() => select(warehouses).watch();
//
//   Future<int> insertWarehouse(WarehousesCompanion warehouse) =>
//       into(warehouses).insert(warehouse);
//
//   Future<bool> updateWarehouse(Warehouse warehouse) =>
//       update(warehouses).replace(warehouse);
//
//   Future<int> deleteWarehouse(int id) =>
//       (delete(warehouses)..where((tbl) => tbl.id.equals(id))).go();
// }
