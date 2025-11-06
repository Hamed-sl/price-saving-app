// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_price_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductPriceModel _$ProductPriceModelFromJson(Map<String, dynamic> json) =>
    _ProductPriceModel(
      id: (json['id'] as num?)?.toInt(),
      productId: (json['productId'] as num).toInt(),
      sellPrice1: (json['sellPrice1'] as num?)?.toInt(),
      descSell1: json['descSell1'] as String?,
      sellPrice2: (json['sellPrice2'] as num?)?.toInt(),
      sellPrice3: (json['sellPrice3'] as num?)?.toInt(),
      buyPrice: (json['buyPrice'] as num?)?.toInt(),
      descBuy: json['descBuy'] as String?,
      consumerPrice: (json['consumerPrice'] as num?)?.toInt(),
      createdAt:
          json['createdAt'] == null
              ? null
              : DateTime.parse(json['createdAt'] as String),
      updatedAt:
          json['updatedAt'] == null
              ? null
              : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$ProductPriceModelToJson(_ProductPriceModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'productId': instance.productId,
      'sellPrice1': instance.sellPrice1,
      'descSell1': instance.descSell1,
      'sellPrice2': instance.sellPrice2,
      'sellPrice3': instance.sellPrice3,
      'buyPrice': instance.buyPrice,
      'descBuy': instance.descBuy,
      'consumerPrice': instance.consumerPrice,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
