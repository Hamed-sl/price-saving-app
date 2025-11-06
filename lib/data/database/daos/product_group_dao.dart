// import 'package:drift/drift.dart';
// import '../database.dart';
// import '../tables/product_groups.dart';
//
// part 'product_group_dao.g.dart';
//
// @DriftAccessor(tables: [ProductGroups])
// class ProductGroupDao extends DatabaseAccessor<Database> with _$ProductGroupDaoMixin {
//   ProductGroupDao(super.db);
//
//   Future<List<ProductGroup>> getAllGroups() => select(productGroups).get();
//
//   Stream<List<ProductGroup>> watchAllGroups() => select(productGroups).watch();
//
//   Future<int> insertGroup(ProductGroupsCompanion group) =>
//       into(productGroups).insert(group);
//
//   Future<bool> updateGroup(ProductGroup group) =>
//       update(productGroups).replace(group);
//
//   Future<int> deleteGroup(int id) =>
//       (delete(productGroups)..where((tbl) => tbl.id.equals(id))).go();
// }
