
import '../../data/database/database.dart';

class ProductWithPrice {
  final Product product;
  final ProductPrice? price;

  ProductWithPrice(this.product, this.price);
}
