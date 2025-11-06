import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/daos/product_price_dao.dart';
import 'database_provider.dart';
final priceDaoProvider = Provider<ProductPriceDao>((ref) {
  final db = ref.watch(databaseProvider);
  return ProductPriceDao(db);
},);