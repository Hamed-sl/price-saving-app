import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database/database.dart';
import '../../data/providers/product_price_dao_provider.dart';
import '../../domain/models/product_price_model.dart';

final addPriceProvider = FutureProvider.family.autoDispose<int, ProductPriceModel>((ref, arg) {
  final dao = ref.watch(priceDaoProvider);
  final companion = ProductPricesCompanion.insert(
    productId: arg.productId,
    buyPrice: Value(arg.buyPrice),
    descBuy: Value(arg.descBuy),
    sellPrice1: Value(arg.sellPrice1),
    sellPrice2: Value(arg.sellPrice2),
    sellPrice3: Value(arg.sellPrice3),
    consumerPrice: Value(arg.consumerPrice),
    descSell1: Value(arg.descSell1),
    createdAt: Value(arg.createdAt),
  );
  return dao.insertPrice(companion);
});

final updatePriceProvider = FutureProvider.family.autoDispose<int, ProductPriceModel>((ref, arg) {
  final dao = ref.watch(priceDaoProvider);
  final companion = ProductPricesCompanion(
    id: Value(arg.id!),
    buyPrice: Value(arg.buyPrice),
    descBuy: Value(arg.descBuy),
    sellPrice1: Value(arg.sellPrice1),
    sellPrice2: Value(arg.sellPrice2),
    sellPrice3: Value(arg.sellPrice3),
    consumerPrice: Value(arg.consumerPrice),
    descSell1: Value(arg.descSell1),
    updatedAt: Value(arg.updatedAt),
  );
  return dao.updatePrice(companion);
});

final deletePriceProvider = FutureProvider.family<int,int>((ref, priceId) {
  final dao = ref.watch(priceDaoProvider);
  return dao.deletePrice(priceId);
},);