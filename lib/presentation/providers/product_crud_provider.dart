import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database/database.dart';
import '../../data/providers/product_dao_provider.dart';
import '../../domain/models/product_model.dart';

final addProductProvider = FutureProvider.family.autoDispose<int, ProductModel>((ref, arg) {
  final dao = ref.watch(productDaoProvider);
  final companion = ProductsCompanion.insert(
    name: arg.name,
    createdAt: Value(arg.createdAt),
    description: Value(arg.description),
    series: Value(arg.series),
  );
  return dao.insertProduct(companion);
});

final updateProductProvider = FutureProvider.family.autoDispose<int, ProductModel>((ref, arg) {
  final dao = ref.watch(productDaoProvider);
  final companion = ProductsCompanion(
    id: Value(arg.id!),
    updatedAt: Value(arg.updatedAt),
    name: Value(arg.name),
    description: Value(arg.description),
    series: Value(arg.series),
  );
  return dao.updateProduct(companion);
});

final deleteProductProvider = FutureProvider.family<int, int>((ref, productId) {
  final dao = ref.watch(productDaoProvider);
  return dao.deleteProduct(productId);
});