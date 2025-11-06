import 'package:drift/drift.dart';

import '../../data/database/database.dart';
import '../../domain/models/product_model.dart';

extension ProductMapper on Product {
  ProductModel toModel() {
    return ProductModel(
      id: id,
      name: name,
      createdAt: createdAt,
      updatedAt: updatedAt,
      series: series,
      picture: picture,
      description: description,
    );
  }
}

extension ProductModelMapper on ProductModel {
  ProductsCompanion toCompanion() {
    return ProductsCompanion(
      name: Value(name),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      series: Value(series),
      picture: Value(picture),
      description: Value(description),
    );
  }
}
