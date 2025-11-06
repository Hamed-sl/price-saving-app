import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers/product_dao_provider.dart';

// final productListProvider = FutureProvider((ref) {
//   final dao = ref.watch(productDaoProvider);
//   return dao.getAllProducts();
// });
// final searchProductsProvider = FutureProvider.autoDispose((ref) async{
//   final dao = ref.watch(productDaoProvider);
//   final query = ref.watch(searchQueryProvider);
//   return dao.searchProducts(query);
// },);
// final productsWithPriceListProvider = FutureProvider.autoDispose<List<ProductWithPrice>>((ref) async {
//   final dao = ref.watch(productDaoProvider);
//   return dao.getAllProductsWithPrice();
// },);

final searchControllerProvider = Provider.autoDispose<TextEditingController>((ref) {
  final controller = TextEditingController();
  ref.onDispose(() => controller.dispose()); //! move focus node dispose to there
  return controller;
},);
final searchQueryProvider = StateProvider.autoDispose<String>((ref) => "");

final searchProductsWithPriceProvider = FutureProvider.autoDispose((ref) async{
  final dao = ref.watch(productDaoProvider);
  final query = ref.watch(searchQueryProvider);
  return dao.searchProductWithPrice(query);
},);