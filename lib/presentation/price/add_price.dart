import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:prices/services/calculator_keyboard/custom_textfield.dart';
import '../../domain/models/product_price_model.dart';
import '../../services/calculator_keyboard/custom_keyboard.dart';
import '../../services/calculator_keyboard/keyboard_provider.dart';
import '../../style/constants.dart';
import '../providers/price_crud_provider.dart';
import '../providers/price_list_provider.dart';
import '../providers/product_list_provider.dart';

class AddPricePage extends ConsumerStatefulWidget {
  final int productId;
  const AddPricePage({super.key, required this.productId});

  @override
  ConsumerState createState() => _AddPricePageState();
}

class _AddPricePageState extends ConsumerState<AddPricePage> {
  late final TextEditingController buyPriceController;
  late final TextEditingController sellPrice1Controller;
  late final TextEditingController sellPrice2Controller;
  late final TextEditingController sellPrice3Controller;
  late final TextEditingController consumerPriceController;
  late final TextEditingController descBuyController;
  late final TextEditingController descSellController;

  final buyFocus = FocusNode();
  final sell1Focus = FocusNode();
  final sell2Focus = FocusNode();
  final sell3Focus = FocusNode();
  final consumerFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    buyPriceController = TextEditingController();
    sellPrice1Controller = TextEditingController();
    sellPrice2Controller = TextEditingController();
    sellPrice3Controller = TextEditingController();
    consumerPriceController = TextEditingController();
    descBuyController = TextEditingController();
    descSellController = TextEditingController();
  }

  @override
  void dispose() {
    buyPriceController.dispose();
    sellPrice1Controller.dispose();
    sellPrice2Controller.dispose();
    sellPrice3Controller.dispose();
    consumerPriceController.dispose();
    descBuyController.dispose();
    descSellController.dispose();
    buyFocus.dispose();
    sell1Focus.dispose();
    sell2Focus.dispose();
    sell3Focus.dispose();
    consumerFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme
        .apply(bodyColor: colors.onSurface)
        .bodyLarge!
        .copyWith(fontWeight: FontWeight.w900, color: colors.onSurface);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colors.primary,
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: Icon(Icons.arrow_back, color: colors.onPrimary),
        ),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppConstants.horizontalPadding + 10,
            vertical: AppConstants.verticalPadding,
          ),
          child: Stack(
            children: [
              Column(
                // spacing: 10.0,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //> buy price
                  Text('قیمت خرید :', style: textTheme),
                  CustomTextField(
                    label: 'buy',
                    controller: buyPriceController,
                    focusNode: buyFocus,
                  ),
                  SizedBox(height: 15.0),
                  //> consumer price
                  Text('قیمت مصرف‌کننده :', style: textTheme),
                  CustomTextField(
                    label: 'consumer',
                    controller: consumerPriceController,
                    focusNode: consumerFocus,
                  ),
                  SizedBox(height: 15.0),
                  //> sell price 1
                  Text('قیمت فروش :', style: textTheme),
                  CustomTextField(
                    label: 'sell1',
                    controller: sellPrice1Controller,
                    focusNode: sell1Focus,
                  ),
                  SizedBox(height: 15.0),
                  //> sell price 2
                  Text('قیمت فروش ۲ :', style: textTheme),
                  CustomTextField(
                    label: 'sell2',
                    controller: sellPrice2Controller,
                    focusNode: sell2Focus,
                  ),
                  SizedBox(height: 15.0),
                  //> sell price 3
                  Text('قیمت فروش ۳ :', style: textTheme),
                  CustomTextField(
                    label: 'sell3',
                    controller: sellPrice3Controller,
                    focusNode: sell3Focus,
                  ),
                  SizedBox(height: 15.0),
                  //> description buy
                  Text('توضیحات خرید :', style: textTheme),
                  TextField(
                    controller: descBuyController,
                    maxLines: 5,
                    textDirection: TextDirection.rtl,
                    keyboardType: TextInputType.multiline,
                    style: textTheme,
                    textAlignVertical: TextAlignVertical.center,
                    decoration: InputDecoration.collapsed(
                      hintText: 'توضیحات',
                      hintStyle: textTheme.copyWith(color: colors.primary.withAlpha(80)),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 15.0),
                  //> description sell
                  Text('توضیحات فروش :', style: textTheme),
                  TextField(
                    controller: descSellController,
                    maxLines: 5,
                    textDirection: TextDirection.rtl,
                    keyboardType: TextInputType.multiline,
                    style: textTheme.copyWith(color: colors.onSurface),
                    textAlignVertical: TextAlignVertical.center,
                    decoration: InputDecoration.collapsed(
                      hintText: 'توضیحات',
                      hintStyle: textTheme.copyWith(color: colors.primary.withAlpha(80)),
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final buyPrice = buyPriceController.text.trim().replaceAll(RegExp((r'[^0-9]')), '');
          final sellPrice1 = sellPrice1Controller.text.trim().replaceAll(RegExp((r'[^0-9]')), '');
          final sellPrice2 = sellPrice2Controller.text.trim().replaceAll(RegExp((r'[^0-9]')), '');
          final sellPrice3 = sellPrice3Controller.text.trim().replaceAll(RegExp((r'[^0-9]')), '');
          final consumerPrice = consumerPriceController.text.trim().replaceAll(
            RegExp((r'[^0-9]')),
            '',
          );
          final price = ProductPriceModel(
            productId: widget.productId,
            buyPrice: int.tryParse(buyPrice),
            consumerPrice: int.tryParse(consumerPrice),
            sellPrice1: int.tryParse(sellPrice1),
            sellPrice2: int.tryParse(sellPrice2),
            sellPrice3: int.tryParse(sellPrice3),
            descBuy: descBuyController.text,
            descSell1: descSellController.text,
            createdAt: DateTime.now(),
          );
          if (buyPrice.isNotEmpty) {
            await ref.read(addPriceProvider(price).future);
            ref.invalidate(priceListProvider);
            ref.invalidate(searchProductsWithPriceProvider);
            context.pop();
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('لطفا قیمت خرید را وارد کنید', textDirection: TextDirection.rtl),
              ),
            );
          }
        },
        child: Icon(Icons.save),
      ),
    );
  }
}
