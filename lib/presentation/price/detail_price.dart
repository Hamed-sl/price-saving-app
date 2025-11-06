import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:prices/services/thousand_separator.dart';
import '../../data/database/database.dart';
import '../../domain/models/product_price_model.dart';
import '../../services/calculator_keyboard/custom_textfield.dart';
import '../../style/constants.dart';
import '../providers/price_crud_provider.dart';
import '../providers/price_list_provider.dart';
import '../providers/product_list_provider.dart';

class DetailPricePage extends ConsumerStatefulWidget {
  final ProductPrice price;
  const DetailPricePage({super.key, required this.price});

  @override
  ConsumerState createState() => _DetailPricePageState();
}

class _DetailPricePageState extends ConsumerState<DetailPricePage> {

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
    buyPriceController.text = widget.price.buyPrice.toString().withThousands();
    sellPrice1Controller.text = (widget.price.sellPrice1 == null) ? '' : widget.price.sellPrice1.toString().withThousands();
    sellPrice2Controller.text = (widget.price.sellPrice2 == null) ? '' : widget.price.sellPrice2.toString().withThousands();
    sellPrice3Controller.text = (widget.price.sellPrice3 == null) ? '' : widget.price.sellPrice3.toString().withThousands();
    consumerPriceController.text = (widget.price.consumerPrice == null) ? '' : widget.price.consumerPrice.toString().withThousands();
    descBuyController.text = (widget.price.descBuy == null) ? '' : widget.price.descBuy.toString();
    descSellController.text = (widget.price.descSell1 == null) ? '' : widget.price.descSell1.toString();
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
        actionsPadding: EdgeInsets.symmetric(horizontal: 15.0),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: Icon(Icons.arrow_back, color: colors.onPrimary),
        ),
        actions: [
          //> Delete price
          Directionality(
            textDirection: TextDirection.rtl,
            child: TextButton.icon(
              label: Text('حذف قیمت', style: textTheme.copyWith(color: colors.error, fontSize: 14.0)),
              icon: Icon(Icons.delete_rounded),
              style: ButtonStyle(
                iconColor: WidgetStateProperty.all(colors.error),
                backgroundColor: WidgetStateProperty.all(colors.onPrimary),
              ),
              onPressed: () async {
                //> dialog
                showCupertinoDialog(
                  context: context,
                  barrierDismissible: true,
                  builder: (context) {
                    return Directionality(
                      textDirection: TextDirection.rtl,
                      child: CupertinoAlertDialog(
                        title: Column(
                          children: [
                            Icon(Icons.report_problem_rounded,size: 28.0, color: colors.error,),
                            SizedBox(height: 5.0),
                            Text('حذف قیمت', style: textTheme.copyWith(color: colors.error),),
                            SizedBox(height: 20.0),
                          ],
                        ),
                        content: SizedBox(
                          height: 40.0,
                          child: Text('آیا از حذف قیمت مطمئن هستید؟', style: textTheme.copyWith(color: colors.onSurface),),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              context.pop();
                            },
                            style: ButtonStyle(minimumSize: WidgetStateProperty.all(Size(30, 70))),
                            child: Text('انصراف', style: textTheme.copyWith(color: colors.primary)),
                          ),
                          TextButton(
                            onPressed: () {
                              ref.read(deletePriceProvider(widget.price.id));
                              ref.invalidate(priceListProvider);
                              ref.invalidate(searchProductsWithPriceProvider);
                              context.pop();
                              context.pop();
                            },
                            child: Text('حذف', style: textTheme.copyWith(color: colors.error)),
                          ),
                        ],
                      ),
                    );
                  },
                );

              },
            ),
          ),
        ],
      ),
      body:  Directionality(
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
      floatingActionButton: FloatingActionButton.extended(
        label: Text('بروزرسانی', style: textTheme.copyWith(color: colors.onPrimaryContainer),),
        icon: Icon(Icons.save_as_rounded, color: colors.onPrimaryContainer,),
        onPressed: () async {
          final buyPrice = buyPriceController.text.trim().replaceAll(RegExp((r'[^0-9]')), '');
          final sellPrice1 = sellPrice1Controller.text.trim().replaceAll(RegExp((r'[^0-9]')), '');
          final sellPrice2 = sellPrice2Controller.text.trim().replaceAll(RegExp((r'[^0-9]')), '');
          final sellPrice3 = sellPrice3Controller.text.trim().replaceAll(RegExp((r'[^0-9]')), '');
          final consumerPrice = consumerPriceController.text.trim().replaceAll(RegExp((r'[^0-9]')), '');
          final nPrice = ProductPriceModel(
            id: widget.price.id,
            productId: widget.price.productId,
            buyPrice: int.tryParse(buyPrice),
            consumerPrice: int.tryParse(consumerPrice),
            sellPrice1: int.tryParse(sellPrice1),
            sellPrice2: int.tryParse(sellPrice2),
            sellPrice3: int.tryParse(sellPrice3),
            descBuy: descBuyController.text,
            descSell1: descSellController.text,
            updatedAt: DateTime.now(),
          );
          if (buyPrice.isNotEmpty) {
            await ref.read(updatePriceProvider(nPrice).future);
            ref.invalidate(priceListProvider);
            ref.invalidate(searchProductsWithPriceProvider);
            context.pop();
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('لطفا قیمت خرید را وارد کنید', textDirection: TextDirection.rtl)),
            );
          }
        },
      ),
    );
  }
}
