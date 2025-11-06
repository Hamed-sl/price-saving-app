// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $ProductsTable extends Products with TableInfo<$ProductsTable, Product> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _seriesMeta = const VerificationMeta('series');
  @override
  late final GeneratedColumn<String> series = GeneratedColumn<String>(
    'series',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pictureMeta = const VerificationMeta(
    'picture',
  );
  @override
  late final GeneratedColumn<String> picture = GeneratedColumn<String>(
    'picture',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    createdAt,
    updatedAt,
    series,
    picture,
    description,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'products';
  @override
  VerificationContext validateIntegrity(
    Insertable<Product> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('series')) {
      context.handle(
        _seriesMeta,
        series.isAcceptableOrUnknown(data['series']!, _seriesMeta),
      );
    }
    if (data.containsKey('picture')) {
      context.handle(
        _pictureMeta,
        picture.isAcceptableOrUnknown(data['picture']!, _pictureMeta),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Product map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Product(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      series: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}series'],
      ),
      picture: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}picture'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
    );
  }

  @override
  $ProductsTable createAlias(String alias) {
    return $ProductsTable(attachedDatabase, alias);
  }
}

class Product extends DataClass implements Insertable<Product> {
  final int id;
  final String name;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? series;
  final String? picture;
  final String? description;
  const Product({
    required this.id,
    required this.name,
    this.createdAt,
    this.updatedAt,
    this.series,
    this.picture,
    this.description,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    if (!nullToAbsent || series != null) {
      map['series'] = Variable<String>(series);
    }
    if (!nullToAbsent || picture != null) {
      map['picture'] = Variable<String>(picture);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    return map;
  }

  ProductsCompanion toCompanion(bool nullToAbsent) {
    return ProductsCompanion(
      id: Value(id),
      name: Value(name),
      createdAt:
          createdAt == null && nullToAbsent
              ? const Value.absent()
              : Value(createdAt),
      updatedAt:
          updatedAt == null && nullToAbsent
              ? const Value.absent()
              : Value(updatedAt),
      series:
          series == null && nullToAbsent ? const Value.absent() : Value(series),
      picture:
          picture == null && nullToAbsent
              ? const Value.absent()
              : Value(picture),
      description:
          description == null && nullToAbsent
              ? const Value.absent()
              : Value(description),
    );
  }

  factory Product.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Product(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      series: serializer.fromJson<String?>(json['series']),
      picture: serializer.fromJson<String?>(json['picture']),
      description: serializer.fromJson<String?>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'series': serializer.toJson<String?>(series),
      'picture': serializer.toJson<String?>(picture),
      'description': serializer.toJson<String?>(description),
    };
  }

  Product copyWith({
    int? id,
    String? name,
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    Value<String?> series = const Value.absent(),
    Value<String?> picture = const Value.absent(),
    Value<String?> description = const Value.absent(),
  }) => Product(
    id: id ?? this.id,
    name: name ?? this.name,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    series: series.present ? series.value : this.series,
    picture: picture.present ? picture.value : this.picture,
    description: description.present ? description.value : this.description,
  );
  Product copyWithCompanion(ProductsCompanion data) {
    return Product(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      series: data.series.present ? data.series.value : this.series,
      picture: data.picture.present ? data.picture.value : this.picture,
      description:
          data.description.present ? data.description.value : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Product(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('series: $series, ')
          ..write('picture: $picture, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, createdAt, updatedAt, series, picture, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Product &&
          other.id == this.id &&
          other.name == this.name &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.series == this.series &&
          other.picture == this.picture &&
          other.description == this.description);
}

class ProductsCompanion extends UpdateCompanion<Product> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<String?> series;
  final Value<String?> picture;
  final Value<String?> description;
  const ProductsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.series = const Value.absent(),
    this.picture = const Value.absent(),
    this.description = const Value.absent(),
  });
  ProductsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.series = const Value.absent(),
    this.picture = const Value.absent(),
    this.description = const Value.absent(),
  }) : name = Value(name);
  static Insertable<Product> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? series,
    Expression<String>? picture,
    Expression<String>? description,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (series != null) 'series': series,
      if (picture != null) 'picture': picture,
      if (description != null) 'description': description,
    });
  }

  ProductsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<String?>? series,
    Value<String?>? picture,
    Value<String?>? description,
  }) {
    return ProductsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      series: series ?? this.series,
      picture: picture ?? this.picture,
      description: description ?? this.description,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (series.present) {
      map['series'] = Variable<String>(series.value);
    }
    if (picture.present) {
      map['picture'] = Variable<String>(picture.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('series: $series, ')
          ..write('picture: $picture, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }
}

class $ProductPricesTable extends ProductPrices
    with TableInfo<$ProductPricesTable, ProductPrice> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductPricesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES products (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _sellPrice1Meta = const VerificationMeta(
    'sellPrice1',
  );
  @override
  late final GeneratedColumn<int> sellPrice1 = GeneratedColumn<int>(
    'sell_price1',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descSell1Meta = const VerificationMeta(
    'descSell1',
  );
  @override
  late final GeneratedColumn<String> descSell1 = GeneratedColumn<String>(
    'desc_sell1',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sellPrice2Meta = const VerificationMeta(
    'sellPrice2',
  );
  @override
  late final GeneratedColumn<int> sellPrice2 = GeneratedColumn<int>(
    'sell_price2',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sellPrice3Meta = const VerificationMeta(
    'sellPrice3',
  );
  @override
  late final GeneratedColumn<int> sellPrice3 = GeneratedColumn<int>(
    'sell_price3',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _buyPriceMeta = const VerificationMeta(
    'buyPrice',
  );
  @override
  late final GeneratedColumn<int> buyPrice = GeneratedColumn<int>(
    'buy_price',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descBuyMeta = const VerificationMeta(
    'descBuy',
  );
  @override
  late final GeneratedColumn<String> descBuy = GeneratedColumn<String>(
    'desc_buy',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _consumerPriceMeta = const VerificationMeta(
    'consumerPrice',
  );
  @override
  late final GeneratedColumn<int> consumerPrice = GeneratedColumn<int>(
    'consumer_price',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    productId,
    sellPrice1,
    descSell1,
    sellPrice2,
    sellPrice3,
    buyPrice,
    descBuy,
    consumerPrice,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'product_prices';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProductPrice> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('sell_price1')) {
      context.handle(
        _sellPrice1Meta,
        sellPrice1.isAcceptableOrUnknown(data['sell_price1']!, _sellPrice1Meta),
      );
    }
    if (data.containsKey('desc_sell1')) {
      context.handle(
        _descSell1Meta,
        descSell1.isAcceptableOrUnknown(data['desc_sell1']!, _descSell1Meta),
      );
    }
    if (data.containsKey('sell_price2')) {
      context.handle(
        _sellPrice2Meta,
        sellPrice2.isAcceptableOrUnknown(data['sell_price2']!, _sellPrice2Meta),
      );
    }
    if (data.containsKey('sell_price3')) {
      context.handle(
        _sellPrice3Meta,
        sellPrice3.isAcceptableOrUnknown(data['sell_price3']!, _sellPrice3Meta),
      );
    }
    if (data.containsKey('buy_price')) {
      context.handle(
        _buyPriceMeta,
        buyPrice.isAcceptableOrUnknown(data['buy_price']!, _buyPriceMeta),
      );
    }
    if (data.containsKey('desc_buy')) {
      context.handle(
        _descBuyMeta,
        descBuy.isAcceptableOrUnknown(data['desc_buy']!, _descBuyMeta),
      );
    }
    if (data.containsKey('consumer_price')) {
      context.handle(
        _consumerPriceMeta,
        consumerPrice.isAcceptableOrUnknown(
          data['consumer_price']!,
          _consumerPriceMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProductPrice map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductPrice(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      productId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}product_id'],
          )!,
      sellPrice1: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sell_price1'],
      ),
      descSell1: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}desc_sell1'],
      ),
      sellPrice2: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sell_price2'],
      ),
      sellPrice3: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sell_price3'],
      ),
      buyPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}buy_price'],
      ),
      descBuy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}desc_buy'],
      ),
      consumerPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}consumer_price'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
    );
  }

  @override
  $ProductPricesTable createAlias(String alias) {
    return $ProductPricesTable(attachedDatabase, alias);
  }
}

class ProductPrice extends DataClass implements Insertable<ProductPrice> {
  final int id;
  final int productId;
  final int? sellPrice1;
  final String? descSell1;
  final int? sellPrice2;
  final int? sellPrice3;
  final int? buyPrice;
  final String? descBuy;
  final int? consumerPrice;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  const ProductPrice({
    required this.id,
    required this.productId,
    this.sellPrice1,
    this.descSell1,
    this.sellPrice2,
    this.sellPrice3,
    this.buyPrice,
    this.descBuy,
    this.consumerPrice,
    this.createdAt,
    this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['product_id'] = Variable<int>(productId);
    if (!nullToAbsent || sellPrice1 != null) {
      map['sell_price1'] = Variable<int>(sellPrice1);
    }
    if (!nullToAbsent || descSell1 != null) {
      map['desc_sell1'] = Variable<String>(descSell1);
    }
    if (!nullToAbsent || sellPrice2 != null) {
      map['sell_price2'] = Variable<int>(sellPrice2);
    }
    if (!nullToAbsent || sellPrice3 != null) {
      map['sell_price3'] = Variable<int>(sellPrice3);
    }
    if (!nullToAbsent || buyPrice != null) {
      map['buy_price'] = Variable<int>(buyPrice);
    }
    if (!nullToAbsent || descBuy != null) {
      map['desc_buy'] = Variable<String>(descBuy);
    }
    if (!nullToAbsent || consumerPrice != null) {
      map['consumer_price'] = Variable<int>(consumerPrice);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    return map;
  }

  ProductPricesCompanion toCompanion(bool nullToAbsent) {
    return ProductPricesCompanion(
      id: Value(id),
      productId: Value(productId),
      sellPrice1:
          sellPrice1 == null && nullToAbsent
              ? const Value.absent()
              : Value(sellPrice1),
      descSell1:
          descSell1 == null && nullToAbsent
              ? const Value.absent()
              : Value(descSell1),
      sellPrice2:
          sellPrice2 == null && nullToAbsent
              ? const Value.absent()
              : Value(sellPrice2),
      sellPrice3:
          sellPrice3 == null && nullToAbsent
              ? const Value.absent()
              : Value(sellPrice3),
      buyPrice:
          buyPrice == null && nullToAbsent
              ? const Value.absent()
              : Value(buyPrice),
      descBuy:
          descBuy == null && nullToAbsent
              ? const Value.absent()
              : Value(descBuy),
      consumerPrice:
          consumerPrice == null && nullToAbsent
              ? const Value.absent()
              : Value(consumerPrice),
      createdAt:
          createdAt == null && nullToAbsent
              ? const Value.absent()
              : Value(createdAt),
      updatedAt:
          updatedAt == null && nullToAbsent
              ? const Value.absent()
              : Value(updatedAt),
    );
  }

  factory ProductPrice.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductPrice(
      id: serializer.fromJson<int>(json['id']),
      productId: serializer.fromJson<int>(json['productId']),
      sellPrice1: serializer.fromJson<int?>(json['sellPrice1']),
      descSell1: serializer.fromJson<String?>(json['descSell1']),
      sellPrice2: serializer.fromJson<int?>(json['sellPrice2']),
      sellPrice3: serializer.fromJson<int?>(json['sellPrice3']),
      buyPrice: serializer.fromJson<int?>(json['buyPrice']),
      descBuy: serializer.fromJson<String?>(json['descBuy']),
      consumerPrice: serializer.fromJson<int?>(json['consumerPrice']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'productId': serializer.toJson<int>(productId),
      'sellPrice1': serializer.toJson<int?>(sellPrice1),
      'descSell1': serializer.toJson<String?>(descSell1),
      'sellPrice2': serializer.toJson<int?>(sellPrice2),
      'sellPrice3': serializer.toJson<int?>(sellPrice3),
      'buyPrice': serializer.toJson<int?>(buyPrice),
      'descBuy': serializer.toJson<String?>(descBuy),
      'consumerPrice': serializer.toJson<int?>(consumerPrice),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
    };
  }

  ProductPrice copyWith({
    int? id,
    int? productId,
    Value<int?> sellPrice1 = const Value.absent(),
    Value<String?> descSell1 = const Value.absent(),
    Value<int?> sellPrice2 = const Value.absent(),
    Value<int?> sellPrice3 = const Value.absent(),
    Value<int?> buyPrice = const Value.absent(),
    Value<String?> descBuy = const Value.absent(),
    Value<int?> consumerPrice = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
  }) => ProductPrice(
    id: id ?? this.id,
    productId: productId ?? this.productId,
    sellPrice1: sellPrice1.present ? sellPrice1.value : this.sellPrice1,
    descSell1: descSell1.present ? descSell1.value : this.descSell1,
    sellPrice2: sellPrice2.present ? sellPrice2.value : this.sellPrice2,
    sellPrice3: sellPrice3.present ? sellPrice3.value : this.sellPrice3,
    buyPrice: buyPrice.present ? buyPrice.value : this.buyPrice,
    descBuy: descBuy.present ? descBuy.value : this.descBuy,
    consumerPrice:
        consumerPrice.present ? consumerPrice.value : this.consumerPrice,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
  );
  ProductPrice copyWithCompanion(ProductPricesCompanion data) {
    return ProductPrice(
      id: data.id.present ? data.id.value : this.id,
      productId: data.productId.present ? data.productId.value : this.productId,
      sellPrice1:
          data.sellPrice1.present ? data.sellPrice1.value : this.sellPrice1,
      descSell1: data.descSell1.present ? data.descSell1.value : this.descSell1,
      sellPrice2:
          data.sellPrice2.present ? data.sellPrice2.value : this.sellPrice2,
      sellPrice3:
          data.sellPrice3.present ? data.sellPrice3.value : this.sellPrice3,
      buyPrice: data.buyPrice.present ? data.buyPrice.value : this.buyPrice,
      descBuy: data.descBuy.present ? data.descBuy.value : this.descBuy,
      consumerPrice:
          data.consumerPrice.present
              ? data.consumerPrice.value
              : this.consumerPrice,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductPrice(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('sellPrice1: $sellPrice1, ')
          ..write('descSell1: $descSell1, ')
          ..write('sellPrice2: $sellPrice2, ')
          ..write('sellPrice3: $sellPrice3, ')
          ..write('buyPrice: $buyPrice, ')
          ..write('descBuy: $descBuy, ')
          ..write('consumerPrice: $consumerPrice, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    productId,
    sellPrice1,
    descSell1,
    sellPrice2,
    sellPrice3,
    buyPrice,
    descBuy,
    consumerPrice,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductPrice &&
          other.id == this.id &&
          other.productId == this.productId &&
          other.sellPrice1 == this.sellPrice1 &&
          other.descSell1 == this.descSell1 &&
          other.sellPrice2 == this.sellPrice2 &&
          other.sellPrice3 == this.sellPrice3 &&
          other.buyPrice == this.buyPrice &&
          other.descBuy == this.descBuy &&
          other.consumerPrice == this.consumerPrice &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ProductPricesCompanion extends UpdateCompanion<ProductPrice> {
  final Value<int> id;
  final Value<int> productId;
  final Value<int?> sellPrice1;
  final Value<String?> descSell1;
  final Value<int?> sellPrice2;
  final Value<int?> sellPrice3;
  final Value<int?> buyPrice;
  final Value<String?> descBuy;
  final Value<int?> consumerPrice;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  const ProductPricesCompanion({
    this.id = const Value.absent(),
    this.productId = const Value.absent(),
    this.sellPrice1 = const Value.absent(),
    this.descSell1 = const Value.absent(),
    this.sellPrice2 = const Value.absent(),
    this.sellPrice3 = const Value.absent(),
    this.buyPrice = const Value.absent(),
    this.descBuy = const Value.absent(),
    this.consumerPrice = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ProductPricesCompanion.insert({
    this.id = const Value.absent(),
    required int productId,
    this.sellPrice1 = const Value.absent(),
    this.descSell1 = const Value.absent(),
    this.sellPrice2 = const Value.absent(),
    this.sellPrice3 = const Value.absent(),
    this.buyPrice = const Value.absent(),
    this.descBuy = const Value.absent(),
    this.consumerPrice = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : productId = Value(productId);
  static Insertable<ProductPrice> custom({
    Expression<int>? id,
    Expression<int>? productId,
    Expression<int>? sellPrice1,
    Expression<String>? descSell1,
    Expression<int>? sellPrice2,
    Expression<int>? sellPrice3,
    Expression<int>? buyPrice,
    Expression<String>? descBuy,
    Expression<int>? consumerPrice,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (productId != null) 'product_id': productId,
      if (sellPrice1 != null) 'sell_price1': sellPrice1,
      if (descSell1 != null) 'desc_sell1': descSell1,
      if (sellPrice2 != null) 'sell_price2': sellPrice2,
      if (sellPrice3 != null) 'sell_price3': sellPrice3,
      if (buyPrice != null) 'buy_price': buyPrice,
      if (descBuy != null) 'desc_buy': descBuy,
      if (consumerPrice != null) 'consumer_price': consumerPrice,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ProductPricesCompanion copyWith({
    Value<int>? id,
    Value<int>? productId,
    Value<int?>? sellPrice1,
    Value<String?>? descSell1,
    Value<int?>? sellPrice2,
    Value<int?>? sellPrice3,
    Value<int?>? buyPrice,
    Value<String?>? descBuy,
    Value<int?>? consumerPrice,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
  }) {
    return ProductPricesCompanion(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      sellPrice1: sellPrice1 ?? this.sellPrice1,
      descSell1: descSell1 ?? this.descSell1,
      sellPrice2: sellPrice2 ?? this.sellPrice2,
      sellPrice3: sellPrice3 ?? this.sellPrice3,
      buyPrice: buyPrice ?? this.buyPrice,
      descBuy: descBuy ?? this.descBuy,
      consumerPrice: consumerPrice ?? this.consumerPrice,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (sellPrice1.present) {
      map['sell_price1'] = Variable<int>(sellPrice1.value);
    }
    if (descSell1.present) {
      map['desc_sell1'] = Variable<String>(descSell1.value);
    }
    if (sellPrice2.present) {
      map['sell_price2'] = Variable<int>(sellPrice2.value);
    }
    if (sellPrice3.present) {
      map['sell_price3'] = Variable<int>(sellPrice3.value);
    }
    if (buyPrice.present) {
      map['buy_price'] = Variable<int>(buyPrice.value);
    }
    if (descBuy.present) {
      map['desc_buy'] = Variable<String>(descBuy.value);
    }
    if (consumerPrice.present) {
      map['consumer_price'] = Variable<int>(consumerPrice.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductPricesCompanion(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('sellPrice1: $sellPrice1, ')
          ..write('descSell1: $descSell1, ')
          ..write('sellPrice2: $sellPrice2, ')
          ..write('sellPrice3: $sellPrice3, ')
          ..write('buyPrice: $buyPrice, ')
          ..write('descBuy: $descBuy, ')
          ..write('consumerPrice: $consumerPrice, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$Database extends GeneratedDatabase {
  _$Database(QueryExecutor e) : super(e);
  $DatabaseManager get managers => $DatabaseManager(this);
  late final $ProductsTable products = $ProductsTable(this);
  late final $ProductPricesTable productPrices = $ProductPricesTable(this);
  late final ProductDao productDao = ProductDao(this as Database);
  late final ProductPriceDao productPriceDao = ProductPriceDao(
    this as Database,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [products, productPrices];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'products',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('product_prices', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$ProductsTableCreateCompanionBuilder =
    ProductsCompanion Function({
      Value<int> id,
      required String name,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<String?> series,
      Value<String?> picture,
      Value<String?> description,
    });
typedef $$ProductsTableUpdateCompanionBuilder =
    ProductsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<String?> series,
      Value<String?> picture,
      Value<String?> description,
    });

final class $$ProductsTableReferences
    extends BaseReferences<_$Database, $ProductsTable, Product> {
  $$ProductsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ProductPricesTable, List<ProductPrice>>
  _productPricesRefsTable(_$Database db) => MultiTypedResultKey.fromTable(
    db.productPrices,
    aliasName: $_aliasNameGenerator(db.products.id, db.productPrices.productId),
  );

  $$ProductPricesTableProcessedTableManager get productPricesRefs {
    final manager = $$ProductPricesTableTableManager(
      $_db,
      $_db.productPrices,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_productPricesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProductsTableFilterComposer
    extends Composer<_$Database, $ProductsTable> {
  $$ProductsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get series => $composableBuilder(
    column: $table.series,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get picture => $composableBuilder(
    column: $table.picture,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> productPricesRefs(
    Expression<bool> Function($$ProductPricesTableFilterComposer f) f,
  ) {
    final $$ProductPricesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.productPrices,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductPricesTableFilterComposer(
            $db: $db,
            $table: $db.productPrices,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProductsTableOrderingComposer
    extends Composer<_$Database, $ProductsTable> {
  $$ProductsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get series => $composableBuilder(
    column: $table.series,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get picture => $composableBuilder(
    column: $table.picture,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProductsTableAnnotationComposer
    extends Composer<_$Database, $ProductsTable> {
  $$ProductsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get series =>
      $composableBuilder(column: $table.series, builder: (column) => column);

  GeneratedColumn<String> get picture =>
      $composableBuilder(column: $table.picture, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  Expression<T> productPricesRefs<T extends Object>(
    Expression<T> Function($$ProductPricesTableAnnotationComposer a) f,
  ) {
    final $$ProductPricesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.productPrices,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductPricesTableAnnotationComposer(
            $db: $db,
            $table: $db.productPrices,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProductsTableTableManager
    extends
        RootTableManager<
          _$Database,
          $ProductsTable,
          Product,
          $$ProductsTableFilterComposer,
          $$ProductsTableOrderingComposer,
          $$ProductsTableAnnotationComposer,
          $$ProductsTableCreateCompanionBuilder,
          $$ProductsTableUpdateCompanionBuilder,
          (Product, $$ProductsTableReferences),
          Product,
          PrefetchHooks Function({bool productPricesRefs})
        > {
  $$ProductsTableTableManager(_$Database db, $ProductsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$ProductsTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$ProductsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$ProductsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<String?> series = const Value.absent(),
                Value<String?> picture = const Value.absent(),
                Value<String?> description = const Value.absent(),
              }) => ProductsCompanion(
                id: id,
                name: name,
                createdAt: createdAt,
                updatedAt: updatedAt,
                series: series,
                picture: picture,
                description: description,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<String?> series = const Value.absent(),
                Value<String?> picture = const Value.absent(),
                Value<String?> description = const Value.absent(),
              }) => ProductsCompanion.insert(
                id: id,
                name: name,
                createdAt: createdAt,
                updatedAt: updatedAt,
                series: series,
                picture: picture,
                description: description,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$ProductsTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({productPricesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (productPricesRefs) db.productPrices,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (productPricesRefs)
                    await $_getPrefetchedData<
                      Product,
                      $ProductsTable,
                      ProductPrice
                    >(
                      currentTable: table,
                      referencedTable: $$ProductsTableReferences
                          ._productPricesRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).productPricesRefs,
                      referencedItemsForCurrentItem:
                          (item, referencedItems) => referencedItems.where(
                            (e) => e.productId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ProductsTableProcessedTableManager =
    ProcessedTableManager<
      _$Database,
      $ProductsTable,
      Product,
      $$ProductsTableFilterComposer,
      $$ProductsTableOrderingComposer,
      $$ProductsTableAnnotationComposer,
      $$ProductsTableCreateCompanionBuilder,
      $$ProductsTableUpdateCompanionBuilder,
      (Product, $$ProductsTableReferences),
      Product,
      PrefetchHooks Function({bool productPricesRefs})
    >;
typedef $$ProductPricesTableCreateCompanionBuilder =
    ProductPricesCompanion Function({
      Value<int> id,
      required int productId,
      Value<int?> sellPrice1,
      Value<String?> descSell1,
      Value<int?> sellPrice2,
      Value<int?> sellPrice3,
      Value<int?> buyPrice,
      Value<String?> descBuy,
      Value<int?> consumerPrice,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
    });
typedef $$ProductPricesTableUpdateCompanionBuilder =
    ProductPricesCompanion Function({
      Value<int> id,
      Value<int> productId,
      Value<int?> sellPrice1,
      Value<String?> descSell1,
      Value<int?> sellPrice2,
      Value<int?> sellPrice3,
      Value<int?> buyPrice,
      Value<String?> descBuy,
      Value<int?> consumerPrice,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
    });

final class $$ProductPricesTableReferences
    extends BaseReferences<_$Database, $ProductPricesTable, ProductPrice> {
  $$ProductPricesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProductsTable _productIdTable(_$Database db) =>
      db.products.createAlias(
        $_aliasNameGenerator(db.productPrices.productId, db.products.id),
      );

  $$ProductsTableProcessedTableManager get productId {
    final $_column = $_itemColumn<int>('product_id')!;

    final manager = $$ProductsTableTableManager(
      $_db,
      $_db.products,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProductPricesTableFilterComposer
    extends Composer<_$Database, $ProductPricesTable> {
  $$ProductPricesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sellPrice1 => $composableBuilder(
    column: $table.sellPrice1,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descSell1 => $composableBuilder(
    column: $table.descSell1,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sellPrice2 => $composableBuilder(
    column: $table.sellPrice2,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sellPrice3 => $composableBuilder(
    column: $table.sellPrice3,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get buyPrice => $composableBuilder(
    column: $table.buyPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descBuy => $composableBuilder(
    column: $table.descBuy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get consumerPrice => $composableBuilder(
    column: $table.consumerPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProductsTableFilterComposer get productId {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableFilterComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductPricesTableOrderingComposer
    extends Composer<_$Database, $ProductPricesTable> {
  $$ProductPricesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sellPrice1 => $composableBuilder(
    column: $table.sellPrice1,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descSell1 => $composableBuilder(
    column: $table.descSell1,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sellPrice2 => $composableBuilder(
    column: $table.sellPrice2,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sellPrice3 => $composableBuilder(
    column: $table.sellPrice3,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get buyPrice => $composableBuilder(
    column: $table.buyPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descBuy => $composableBuilder(
    column: $table.descBuy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get consumerPrice => $composableBuilder(
    column: $table.consumerPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProductsTableOrderingComposer get productId {
    final $$ProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableOrderingComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductPricesTableAnnotationComposer
    extends Composer<_$Database, $ProductPricesTable> {
  $$ProductPricesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get sellPrice1 => $composableBuilder(
    column: $table.sellPrice1,
    builder: (column) => column,
  );

  GeneratedColumn<String> get descSell1 =>
      $composableBuilder(column: $table.descSell1, builder: (column) => column);

  GeneratedColumn<int> get sellPrice2 => $composableBuilder(
    column: $table.sellPrice2,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sellPrice3 => $composableBuilder(
    column: $table.sellPrice3,
    builder: (column) => column,
  );

  GeneratedColumn<int> get buyPrice =>
      $composableBuilder(column: $table.buyPrice, builder: (column) => column);

  GeneratedColumn<String> get descBuy =>
      $composableBuilder(column: $table.descBuy, builder: (column) => column);

  GeneratedColumn<int> get consumerPrice => $composableBuilder(
    column: $table.consumerPrice,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProductsTableAnnotationComposer get productId {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductPricesTableTableManager
    extends
        RootTableManager<
          _$Database,
          $ProductPricesTable,
          ProductPrice,
          $$ProductPricesTableFilterComposer,
          $$ProductPricesTableOrderingComposer,
          $$ProductPricesTableAnnotationComposer,
          $$ProductPricesTableCreateCompanionBuilder,
          $$ProductPricesTableUpdateCompanionBuilder,
          (ProductPrice, $$ProductPricesTableReferences),
          ProductPrice,
          PrefetchHooks Function({bool productId})
        > {
  $$ProductPricesTableTableManager(_$Database db, $ProductPricesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$ProductPricesTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () =>
                  $$ProductPricesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$ProductPricesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> productId = const Value.absent(),
                Value<int?> sellPrice1 = const Value.absent(),
                Value<String?> descSell1 = const Value.absent(),
                Value<int?> sellPrice2 = const Value.absent(),
                Value<int?> sellPrice3 = const Value.absent(),
                Value<int?> buyPrice = const Value.absent(),
                Value<String?> descBuy = const Value.absent(),
                Value<int?> consumerPrice = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
              }) => ProductPricesCompanion(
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
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int productId,
                Value<int?> sellPrice1 = const Value.absent(),
                Value<String?> descSell1 = const Value.absent(),
                Value<int?> sellPrice2 = const Value.absent(),
                Value<int?> sellPrice3 = const Value.absent(),
                Value<int?> buyPrice = const Value.absent(),
                Value<String?> descBuy = const Value.absent(),
                Value<int?> consumerPrice = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
              }) => ProductPricesCompanion.insert(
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
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$ProductPricesTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({productId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (productId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.productId,
                            referencedTable: $$ProductPricesTableReferences
                                ._productIdTable(db),
                            referencedColumn:
                                $$ProductPricesTableReferences
                                    ._productIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ProductPricesTableProcessedTableManager =
    ProcessedTableManager<
      _$Database,
      $ProductPricesTable,
      ProductPrice,
      $$ProductPricesTableFilterComposer,
      $$ProductPricesTableOrderingComposer,
      $$ProductPricesTableAnnotationComposer,
      $$ProductPricesTableCreateCompanionBuilder,
      $$ProductPricesTableUpdateCompanionBuilder,
      (ProductPrice, $$ProductPricesTableReferences),
      ProductPrice,
      PrefetchHooks Function({bool productId})
    >;

class $DatabaseManager {
  final _$Database _db;
  $DatabaseManager(this._db);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db, _db.products);
  $$ProductPricesTableTableManager get productPrices =>
      $$ProductPricesTableTableManager(_db, _db.productPrices);
}
