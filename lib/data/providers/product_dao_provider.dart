import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/daos/product_dao.dart';
import 'database_provider.dart';

final productDaoProvider = Provider<ProductDao>((ref) {
  final db = ref.watch(databaseProvider);
  return ProductDao(db);
});
