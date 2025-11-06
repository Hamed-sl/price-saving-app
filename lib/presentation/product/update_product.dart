import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/database/database.dart';
import '../../domain/models/product_model.dart';
import '../../style/constants.dart';
import '../providers/product_crud_provider.dart';
import '../providers/product_list_provider.dart';

class UpdateProductPage extends ConsumerWidget {
  final Product product;
  const UpdateProductPage({super.key, required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final spaceBetween = 70.0;

    TextEditingController nameController = TextEditingController();
    TextEditingController seriesController = TextEditingController();
    TextEditingController descController = TextEditingController();
    nameController.text = product.name;
    seriesController.text = product.series ?? "";
    descController.text = product.description ?? "";

    // KindSegment selectedKind = KindSegment.one;
    return Scaffold(
      appBar: AppBar(),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppConstants.horizontalPadding + 20,
            vertical: AppConstants.verticalPadding,
          ),
          child: Column(
            spacing: 20.0,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              //> name
              Row(
                children: [
                  SizedBox(
                    width: spaceBetween,
                    child: Text(
                      'نام :',
                      style: textTheme.bodyLarge?.copyWith(color: colors.onSurface),
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      controller: nameController,
                      textDirection: TextDirection.rtl,
                      style: textTheme.bodyLarge?.copyWith(color: colors.onSurface),
                      decoration: InputDecoration(
                        hintText: 'تی‌تاپ',
                        hintStyle: textTheme.bodyLarge?.copyWith(
                          color: colors.primary.withAlpha(80),
                        ),
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
              //> series
              Row(
                children: [
                  SizedBox(
                    width: spaceBetween,
                    child: Text(
                      'سری :',
                      style: textTheme.bodyLarge?.copyWith(color: colors.onSurface),
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      controller: seriesController,
                      style: textTheme.bodyLarge?.copyWith(color: colors.onSurface),
                      decoration: InputDecoration(
                        hint: Text(
                          '۱۲۳',
                          style: textTheme.bodyLarge?.copyWith(color: colors.primary.withAlpha(80)),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              //> description
              Row(
                children: [
                  SizedBox(
                    width: spaceBetween + 10,
                    child: Text(
                      'توضیحات :',
                      style: textTheme.bodyLarge?.copyWith(color: colors.onSurface),
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      controller: descController,
                      maxLines: 5,
                      textDirection: TextDirection.rtl,
                      keyboardType: TextInputType.multiline,
                      style: textTheme.bodyLarge?.copyWith(color: colors.onSurface),
                      textAlignVertical: TextAlignVertical.center,
                      decoration: InputDecoration.collapsed(
                        hintText: 'توضیحات',
                        hintStyle: textTheme.bodyLarge?.copyWith(
                          color: colors.primary.withAlpha(80),
                        ),
                        border: OutlineInputBorder(),
                      ),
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
          final uProduct = ProductModel(
            id: product.id,
            name: nameController.text,
            series: seriesController.text,
            description: descController.text,
            updatedAt: DateTime.now(),
          );
          if (nameController.text.isNotEmpty) {
            await ref.read(updateProductProvider(uProduct).future);
            ref.invalidate(searchProductsWithPriceProvider);
            context.pop();
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('لطفا نام را وارد کنید', textDirection: TextDirection.rtl)),
            );
          }
        },
        child: Icon(Icons.save),
      ),
    );
  }
}
