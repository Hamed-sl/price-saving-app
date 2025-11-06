// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_price_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductPriceModel {

 int? get id; int get productId; int? get sellPrice1; String? get descSell1; int? get sellPrice2; int? get sellPrice3; int? get buyPrice; String? get descBuy; int? get consumerPrice; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of ProductPriceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductPriceModelCopyWith<ProductPriceModel> get copyWith => _$ProductPriceModelCopyWithImpl<ProductPriceModel>(this as ProductPriceModel, _$identity);

  /// Serializes this ProductPriceModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductPriceModel&&(identical(other.id, id) || other.id == id)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.sellPrice1, sellPrice1) || other.sellPrice1 == sellPrice1)&&(identical(other.descSell1, descSell1) || other.descSell1 == descSell1)&&(identical(other.sellPrice2, sellPrice2) || other.sellPrice2 == sellPrice2)&&(identical(other.sellPrice3, sellPrice3) || other.sellPrice3 == sellPrice3)&&(identical(other.buyPrice, buyPrice) || other.buyPrice == buyPrice)&&(identical(other.descBuy, descBuy) || other.descBuy == descBuy)&&(identical(other.consumerPrice, consumerPrice) || other.consumerPrice == consumerPrice)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,productId,sellPrice1,descSell1,sellPrice2,sellPrice3,buyPrice,descBuy,consumerPrice,createdAt,updatedAt);

@override
String toString() {
  return 'ProductPriceModel(id: $id, productId: $productId, sellPrice1: $sellPrice1, descSell1: $descSell1, sellPrice2: $sellPrice2, sellPrice3: $sellPrice3, buyPrice: $buyPrice, descBuy: $descBuy, consumerPrice: $consumerPrice, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $ProductPriceModelCopyWith<$Res>  {
  factory $ProductPriceModelCopyWith(ProductPriceModel value, $Res Function(ProductPriceModel) _then) = _$ProductPriceModelCopyWithImpl;
@useResult
$Res call({
 int? id, int productId, int? sellPrice1, String? descSell1, int? sellPrice2, int? sellPrice3, int? buyPrice, String? descBuy, int? consumerPrice, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$ProductPriceModelCopyWithImpl<$Res>
    implements $ProductPriceModelCopyWith<$Res> {
  _$ProductPriceModelCopyWithImpl(this._self, this._then);

  final ProductPriceModel _self;
  final $Res Function(ProductPriceModel) _then;

/// Create a copy of ProductPriceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? productId = null,Object? sellPrice1 = freezed,Object? descSell1 = freezed,Object? sellPrice2 = freezed,Object? sellPrice3 = freezed,Object? buyPrice = freezed,Object? descBuy = freezed,Object? consumerPrice = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,sellPrice1: freezed == sellPrice1 ? _self.sellPrice1 : sellPrice1 // ignore: cast_nullable_to_non_nullable
as int?,descSell1: freezed == descSell1 ? _self.descSell1 : descSell1 // ignore: cast_nullable_to_non_nullable
as String?,sellPrice2: freezed == sellPrice2 ? _self.sellPrice2 : sellPrice2 // ignore: cast_nullable_to_non_nullable
as int?,sellPrice3: freezed == sellPrice3 ? _self.sellPrice3 : sellPrice3 // ignore: cast_nullable_to_non_nullable
as int?,buyPrice: freezed == buyPrice ? _self.buyPrice : buyPrice // ignore: cast_nullable_to_non_nullable
as int?,descBuy: freezed == descBuy ? _self.descBuy : descBuy // ignore: cast_nullable_to_non_nullable
as String?,consumerPrice: freezed == consumerPrice ? _self.consumerPrice : consumerPrice // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductPriceModel].
extension ProductPriceModelPatterns on ProductPriceModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductPriceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductPriceModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductPriceModel value)  $default,){
final _that = this;
switch (_that) {
case _ProductPriceModel():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductPriceModel value)?  $default,){
final _that = this;
switch (_that) {
case _ProductPriceModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  int productId,  int? sellPrice1,  String? descSell1,  int? sellPrice2,  int? sellPrice3,  int? buyPrice,  String? descBuy,  int? consumerPrice,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductPriceModel() when $default != null:
return $default(_that.id,_that.productId,_that.sellPrice1,_that.descSell1,_that.sellPrice2,_that.sellPrice3,_that.buyPrice,_that.descBuy,_that.consumerPrice,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  int productId,  int? sellPrice1,  String? descSell1,  int? sellPrice2,  int? sellPrice3,  int? buyPrice,  String? descBuy,  int? consumerPrice,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _ProductPriceModel():
return $default(_that.id,_that.productId,_that.sellPrice1,_that.descSell1,_that.sellPrice2,_that.sellPrice3,_that.buyPrice,_that.descBuy,_that.consumerPrice,_that.createdAt,_that.updatedAt);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  int productId,  int? sellPrice1,  String? descSell1,  int? sellPrice2,  int? sellPrice3,  int? buyPrice,  String? descBuy,  int? consumerPrice,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _ProductPriceModel() when $default != null:
return $default(_that.id,_that.productId,_that.sellPrice1,_that.descSell1,_that.sellPrice2,_that.sellPrice3,_that.buyPrice,_that.descBuy,_that.consumerPrice,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductPriceModel implements ProductPriceModel {
  const _ProductPriceModel({this.id, required this.productId, this.sellPrice1, this.descSell1, this.sellPrice2, this.sellPrice3, this.buyPrice, this.descBuy, this.consumerPrice, this.createdAt, this.updatedAt});
  factory _ProductPriceModel.fromJson(Map<String, dynamic> json) => _$ProductPriceModelFromJson(json);

@override final  int? id;
@override final  int productId;
@override final  int? sellPrice1;
@override final  String? descSell1;
@override final  int? sellPrice2;
@override final  int? sellPrice3;
@override final  int? buyPrice;
@override final  String? descBuy;
@override final  int? consumerPrice;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of ProductPriceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductPriceModelCopyWith<_ProductPriceModel> get copyWith => __$ProductPriceModelCopyWithImpl<_ProductPriceModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductPriceModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductPriceModel&&(identical(other.id, id) || other.id == id)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.sellPrice1, sellPrice1) || other.sellPrice1 == sellPrice1)&&(identical(other.descSell1, descSell1) || other.descSell1 == descSell1)&&(identical(other.sellPrice2, sellPrice2) || other.sellPrice2 == sellPrice2)&&(identical(other.sellPrice3, sellPrice3) || other.sellPrice3 == sellPrice3)&&(identical(other.buyPrice, buyPrice) || other.buyPrice == buyPrice)&&(identical(other.descBuy, descBuy) || other.descBuy == descBuy)&&(identical(other.consumerPrice, consumerPrice) || other.consumerPrice == consumerPrice)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,productId,sellPrice1,descSell1,sellPrice2,sellPrice3,buyPrice,descBuy,consumerPrice,createdAt,updatedAt);

@override
String toString() {
  return 'ProductPriceModel(id: $id, productId: $productId, sellPrice1: $sellPrice1, descSell1: $descSell1, sellPrice2: $sellPrice2, sellPrice3: $sellPrice3, buyPrice: $buyPrice, descBuy: $descBuy, consumerPrice: $consumerPrice, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ProductPriceModelCopyWith<$Res> implements $ProductPriceModelCopyWith<$Res> {
  factory _$ProductPriceModelCopyWith(_ProductPriceModel value, $Res Function(_ProductPriceModel) _then) = __$ProductPriceModelCopyWithImpl;
@override @useResult
$Res call({
 int? id, int productId, int? sellPrice1, String? descSell1, int? sellPrice2, int? sellPrice3, int? buyPrice, String? descBuy, int? consumerPrice, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$ProductPriceModelCopyWithImpl<$Res>
    implements _$ProductPriceModelCopyWith<$Res> {
  __$ProductPriceModelCopyWithImpl(this._self, this._then);

  final _ProductPriceModel _self;
  final $Res Function(_ProductPriceModel) _then;

/// Create a copy of ProductPriceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? productId = null,Object? sellPrice1 = freezed,Object? descSell1 = freezed,Object? sellPrice2 = freezed,Object? sellPrice3 = freezed,Object? buyPrice = freezed,Object? descBuy = freezed,Object? consumerPrice = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_ProductPriceModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,sellPrice1: freezed == sellPrice1 ? _self.sellPrice1 : sellPrice1 // ignore: cast_nullable_to_non_nullable
as int?,descSell1: freezed == descSell1 ? _self.descSell1 : descSell1 // ignore: cast_nullable_to_non_nullable
as String?,sellPrice2: freezed == sellPrice2 ? _self.sellPrice2 : sellPrice2 // ignore: cast_nullable_to_non_nullable
as int?,sellPrice3: freezed == sellPrice3 ? _self.sellPrice3 : sellPrice3 // ignore: cast_nullable_to_non_nullable
as int?,buyPrice: freezed == buyPrice ? _self.buyPrice : buyPrice // ignore: cast_nullable_to_non_nullable
as int?,descBuy: freezed == descBuy ? _self.descBuy : descBuy // ignore: cast_nullable_to_non_nullable
as String?,consumerPrice: freezed == consumerPrice ? _self.consumerPrice : consumerPrice // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
