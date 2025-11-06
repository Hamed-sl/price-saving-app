import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:prices/services/thousand_separator.dart';
import 'package:shamsi_date/shamsi_date.dart';

import '../../data/database/database.dart';
import '../../router.dart';
import '../providers/price_list_provider.dart';
import '../providers/product_crud_provider.dart';
import '../providers/product_list_provider.dart';

class PricePage extends ConsumerWidget {
  final Product product;
  const PricePage({super.key, required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final size = MediaQuery.sizeOf(context);

    final priceProvider = ref.watch(priceListProvider(product.id));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colors.primary,
        actionsPadding: EdgeInsets.symmetric(horizontal: 15.0),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: Icon(Icons.arrow_back, color: colors.onPrimary),
        ),
        actions: [
          //> Delete product
          Directionality(
            textDirection: TextDirection.rtl,
            child: TextButton.icon(
              label: Text('حذف کالا', style: textTheme.bodyMedium?.apply(color: colors.error)),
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
                            Text('حذف کالا', style: textTheme.bodyLarge?.apply(color: colors.error),),
                            SizedBox(height: 20.0),
                          ],
                        ),
                        content: SizedBox(
                          height: 40.0,
                          child: Text('آیا از حذف کالا مطمئن هستید؟', style: textTheme.bodyMedium?.apply(color: colors.onSurface),),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              context.pop();
                            },
                            style: ButtonStyle(minimumSize: WidgetStateProperty.all(Size(30, 70))),
                            child: Text('انصراف', style: textTheme.bodyLarge?.apply(color: colors.primary)),
                          ),
                          TextButton(
                            onPressed: () {
                              ref.read(deleteProductProvider(product.id));
                              ref.invalidate(searchProductsWithPriceProvider);
                              context.pop();
                              context.pop();
                            },
                            child: Text('حذف', style: textTheme.bodyLarge?.apply(color: colors.error)),
                          ),
                        ],
                      ),
                    );
                  },
                );

              },
            ),
          ),
          SizedBox(width: 20.0),
          //> Edit product
          Directionality(
            textDirection: TextDirection.rtl,
            child: TextButton.icon(
              onPressed: () async {
                await context.pushNamed(NamedRoute.updateProductName, extra: product);
              },
              label: Text('ویرایش کالا', style: textTheme.bodyMedium?.apply(color: colors.primary)),
              icon: Icon(Icons.edit_rounded),
              style: ButtonStyle(
                iconColor: WidgetStateProperty.all(colors.primary),
                backgroundColor: WidgetStateProperty.all(colors.onPrimary),
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 20.0,),
            Expanded(
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: priceProvider.when(
                  data: (data) {
                    if (data.isEmpty) {
                      return Center(child: Text('No Price found', style: textTheme.bodyLarge));
                    }
                    return ListView.separated(
                      itemCount: data.length,
                      physics: BouncingScrollPhysics(),
                      separatorBuilder: (BuildContext context, int index) => SizedBox(height: 1,child: Divider(color: colors.outline, indent: 20.0,endIndent: 20.0,),),
                      itemBuilder: (context, index) {
                        return ListTile(
                        onTap: () => context.pushNamed(NamedRoute.detailPriceName, extra: data[index]),
                        leading: Icon(Icons.attach_money_rounded, size: 55),
                        title: Text('${data[index].buyPrice ?? 0}'.withThousands(), style: textTheme.bodyLarge!.apply(color: Colors.black, fontWeightDelta: 2),),
                        subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 5.0,
                        children: [
                        Text('فروش:  ${data[index].sellPrice1 ?? 0}'.withThousands(), style: textTheme.bodyMedium!.apply(color: Colors.green),),

                          (data[index].createdAt != null) ?
                        Text('${Jalali.fromDateTime(data[index].createdAt!).year}/'
                        '${Jalali.fromDateTime(data[index].createdAt!).formatter.mm}/'
                        '${Jalali.fromDateTime(data[index].createdAt!).formatter.dd}')
                          : SizedBox(),

                        ],
                        ),
                        subtitleTextStyle: textTheme.bodyMedium!.apply(color: colors.onSurface),
                        trailing: Column(
                        spacing: 5.0,
                        children: [
                        Text('${data[index].consumerPrice ?? 0} :م‌ک'.withThousands(), style: textTheme.bodyMedium!.apply(color: colors.error),),
                        ]),
                        );
                      },
                    );
                  },
                  error: (error, stackTrace) {
                    return Center(
                      child: Text('مشکل \n $error', style: textTheme.bodyMedium!.apply(color: colors.error)),
                    );
                  },
                  loading: () {
                    return Center(child: CircularProgressIndicator(color: colors.secondary));
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        label: Text('افزودن قیمت', style: textTheme.bodyLarge!.copyWith(color: colors.onPrimaryContainer),),
        icon: Icon(Icons.add, color: colors.onPrimaryContainer, ),
        onPressed: () async {
          context.pushNamed(NamedRoute.addPriceName, extra: product.id);
        },
      ),
    );
  }
}
