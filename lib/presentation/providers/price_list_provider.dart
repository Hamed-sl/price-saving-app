import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers/product_price_dao_provider.dart';

final priceListProvider = FutureProvider.family.autoDispose((ref, int productId) {
  final dao = ref.watch(priceDaoProvider);
  return dao.getProductPrices(productId);
},);