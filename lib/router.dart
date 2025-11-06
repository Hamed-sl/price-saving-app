import 'package:go_router/go_router.dart';
import 'data/database/database.dart';
import 'presentation/backup/backup.dart';
import 'presentation/price/detail_price.dart';
import 'presentation/price/price.dart';
import 'presentation/price/add_price.dart';
import 'presentation/product/add_product.dart';
import 'presentation/home/home.dart';
import 'presentation/product/update_product.dart';

class AppRouter {
  AppRouter._();
  static final router = GoRouter(
    initialLocation: NamedRoute.home,
    routes: [
      GoRoute(
        path: NamedRoute.home,
        name: NamedRoute.homeName,
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: NamedRoute.price,
        name: NamedRoute.priceName,
        builder: (context, state) => PricePage(product: state.extra as Product),
      ),
      GoRoute(
        path: NamedRoute.addProduct,
        name: NamedRoute.addProductName,
        builder: (context, state) => const AddProductPage(),
      ),
      GoRoute(
        path: NamedRoute.addPrice,
        name: NamedRoute.addPriceName,
        builder: (context, state) => AddPricePage(productId: state.extra as int,),
      ),
      GoRoute(
        path: NamedRoute.updateProduct,
        name: NamedRoute.updateProductName,
        builder: (context, state) => UpdateProductPage(product: state.extra as Product,),
      ),
      GoRoute(
        path: NamedRoute.detailPrice,
        name: NamedRoute.detailPriceName,
        builder: (context, state) => DetailPricePage(price: state.extra as ProductPrice,),
      ),
      GoRoute(
        path: NamedRoute.backup,
        name: NamedRoute.backupName,
        builder: (context, state) => const BackupPage(),
      ),
    ],
  );
}

class NamedRoute {
  NamedRoute._();
  static const String home = '/';
  static const String homeName = 'home';

  static const String price = '/price';
  static const String priceName = 'price';

  static const String addProduct = '/add_product';
  static const String addProductName = 'add_product';

  static const String addPrice = '/add_price';
  static const String addPriceName = 'add_price';

  static const String updateProduct = '/update_product';
  static const String updateProductName = 'update_product';

  static const String detailPrice = '/detail_price';
  static const String detailPriceName = 'detail_price';

  static const String backup = '/backup';
  static const String backupName = 'backup';
}