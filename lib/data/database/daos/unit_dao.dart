// import 'package:drift/drift.dart';
// import '../database.dart';
// import '../tables/units.dart';
//
// part 'unit_dao.g.dart';
//
// @DriftAccessor(tables: [Units])
// class UnitDao extends DatabaseAccessor<Database> with _$UnitDaoMixin {
//   UnitDao(super.db);
//
//   Future<List<Unit>> getAllUnits() => select(units).get();
//
//   Stream<List<Unit>> watchAllUnits() => select(units).watch();
//
//   Future<int> insertUnit(UnitsCompanion unit) =>
//       into(units).insert(unit);
//
//   Future<bool> updateUnit(Unit unit) =>
//       update(units).replace(unit);
//
//   Future<int> deleteUnit(int id) =>
//       (delete(units)..where((tbl) => tbl.id.equals(id))).go();
// }
