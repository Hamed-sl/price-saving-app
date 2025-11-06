import 'package:drift/drift.dart';

import 'product_groups.dart';
import 'units.dart';

class Products extends Table {
  IntColumn get id => integer().autoIncrement()();
  // IntColumn get kind => integer()();
  TextColumn get name => text()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  // TextColumn get sku => text().nullable()();
  TextColumn get series => text().nullable()();
  // TextColumn get barcode => text().nullable()();
  TextColumn get picture => text().nullable()();
  TextColumn get description => text().nullable()();

  // IntColumn get groupId => integer().references(ProductGroups, #id)();
  // IntColumn get mainUnitId => integer().references(Units, #id)();
  // BoolColumn get hasSubunit => boolean().withDefault(Constant(false))();
  // IntColumn get subUnitId => integer().nullable().references(Units, #id)();
  // IntColumn get conversionFactor => integer().nullable()();
}