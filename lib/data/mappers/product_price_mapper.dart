import 'package:drift/drift.dart';

import '../../data/database/database.dart';
import '../../domain/models/product_price_model.dart';

extension ProductPriceMapper on ProductPrice {
  ProductPriceModel toModel() => ProductPriceModel(
    id: id,
    productId: productId,
    sellPrice1: sellPrice1,
    descSell1: descSell1,
    sellPrice2: sellPrice2,
    sellPrice3: sellPrice3,
    buyPrice: buyPrice,
    descBuy: descBuy,
    consumerPrice: consumerPrice,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}

extension ProductPriceModelMapper on ProductPriceModel {
  ProductPricesCompanion toCompanion() => ProductPricesCompanion(
    // id: Value(id),
    productId: Value(productId),
    sellPrice1: Value(sellPrice1),
    descSell1: Value(descSell1),
    sellPrice2: Value(sellPrice2),
    sellPrice3: Value(sellPrice3),
    buyPrice: Value(buyPrice),
    descBuy: Value(descBuy),
    consumerPrice: Value(consumerPrice),
    createdAt: Value(createdAt),
    updatedAt: Value(updatedAt),
  );
}
