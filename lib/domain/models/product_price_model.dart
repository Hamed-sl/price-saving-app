import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_price_model.freezed.dart';
part 'product_price_model.g.dart';

@freezed
sealed class ProductPriceModel with _$ProductPriceModel {
  const factory ProductPriceModel({
    int? id,
    required int productId,
    int? sellPrice1,
    String? descSell1,
    int? sellPrice2,
    int? sellPrice3,
    int? buyPrice,
    String? descBuy,
    int? consumerPrice,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ProductPriceModel;

  factory ProductPriceModel.fromJson(Map<String, dynamic> json) =>
      _$ProductPriceModelFromJson(json);
}
