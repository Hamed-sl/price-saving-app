import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:prices/services/thousand_separator.dart';
import 'package:shamsi_date/shamsi_date.dart';
import '../../../router.dart';

import '../../style/constants.dart';
import '../providers/product_list_provider.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    // final searchController = TextEditingController();

    // final productProvider = ref.watch(productListProvider);
    final productWithSearchProvider = ref.watch(searchProductsWithPriceProvider);
    final searchController = ref.watch(searchControllerProvider);
    final searchQuery = ref.watch(searchQueryProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colors.primary,
        title: Text('قیمت ها'),
        titleTextStyle: textTheme.titleLarge,
        centerTitle: true,
        actionsPadding: EdgeInsets.symmetric(horizontal: 15.0),
        actions: [
          IconButton(
            onPressed: (){
              context.pushNamed(NamedRoute.backupName);
              FocusManager.instance.primaryFocus?.unfocus();
            },
            icon: Icon(Icons.backup_rounded),
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.all(colors.onPrimary),
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                top: AppConstants.verticalPadding,
                left: AppConstants.horizontalPadding,
                right: AppConstants.horizontalPadding,
              ),
              child: Row(
                children: [
                  //> Search
                  Expanded(
                    child: TextField(
                      textDirection: TextDirection.rtl,
                      controller: searchController,
                      style: textTheme.bodyMedium?.apply(color: colors.primary),
                      autofocus: false,
                      decoration: InputDecoration(
                        hintText: 'جستجو...',
                        hintTextDirection: TextDirection.rtl,
                        border: OutlineInputBorder(),
                        // prefixIcon: const Icon(Icons.search),
                        suffixIcon:
                            searchQuery.isNotEmpty
                                ? IconButton(
                                  onPressed: () {
                                    searchController.clear();
                                    ref.read(searchQueryProvider.notifier).state = '';
                                  },
                                  icon: Icon(Icons.clear),
                                )
                                : null,
                      ),
                      onChanged: (value) {
                        ref.read(searchQueryProvider.notifier).state = value;
                      },
                    ),
                  ),
                  SizedBox(width: 10.0),
                  Icon(Icons.search_outlined,size: 30,),
                ],
              ),
            ),
            SizedBox(height: AppConstants.defaultSpace),
            Expanded(
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: productWithSearchProvider.when(
                  data: (data) {
                    if (data.isEmpty) {
                      return Center(
                        child: Text('هیچ کالایی یافت نشد!', style: textTheme.bodyLarge!.apply(color: colors.onSurface)),
                      );
                    }
                    return ListView.separated(
                      itemCount: data.length,
                      physics: BouncingScrollPhysics(),
                      separatorBuilder: (BuildContext context, int index) => SizedBox(height: 1,child: Divider(color: colors.outline, indent: 20.0,endIndent: 20.0,),),
                      itemBuilder: (context, index) {
                        return ListTile(
                          onTap: () =>
                          {
                            context.pushNamed(NamedRoute.priceName, extra: data[index].product),
                            FocusManager.instance.primaryFocus?.unfocus(),
                          },
                          leading: Icon(Icons.wallet_giftcard_rounded, size: 55),
                          title: Text(data[index].product.name, style: textTheme.bodyLarge!.apply(color: Colors.black, fontWeightDelta: 2),),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 5.0,
                            children: [
                              (data[index].product.series?.isNotEmpty ?? false) ?  Text('سری ${data[index].product.series}') : SizedBox(),
                              Text('${Jalali.fromDateTime(data[index].product.createdAt!).year}/'
                                  '${Jalali.fromDateTime(data[index].product.createdAt!).formatter.mm}/'
                                  '${Jalali.fromDateTime(data[index].product.createdAt!).formatter.dd}'),
                            ],
                          ),
                          subtitleTextStyle: textTheme.bodyMedium!.apply(color: colors.onSurface),
                          trailing: Column(
                            spacing: 5.0,
                              children: [
                                Text('${data[index].price?.buyPrice ?? 0} : خرید'.withThousands(), style: textTheme.bodyMedium!.apply(color: colors.error, fontWeightDelta: 2),),
                                Text('${data[index].price?.sellPrice1 ?? 0} : فروش'.withThousands(), style: textTheme.bodyMedium!.apply(color: colors.primary, fontWeightDelta: 2),),
                              ]),
                        );
                      },
                    );
                  },
                  error: (error, stackTrace) {
                    log('',error: error);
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
        label: Text('افزودن کالا', style: textTheme.bodyLarge!.copyWith(color: colors.onPrimaryContainer),),
        icon: Icon(Icons.add_rounded, color: colors.onPrimaryContainer,),
        onPressed: () => {
          context.pushNamed(NamedRoute.addProductName),
          FocusManager.instance.primaryFocus?.unfocus(),
        },
      ),
    );
  }
}
