import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/product_model.dart';
import '../../style/constants.dart';
import '../providers/product_crud_provider.dart';
import '../providers/product_list_provider.dart';

class AddProductPage extends ConsumerWidget {
  const AddProductPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final spaceBetween = 70.0;

    TextEditingController nameController = TextEditingController();
    TextEditingController seriesController = TextEditingController();
    TextEditingController descController = TextEditingController();

    // KindSegment selectedKind = KindSegment.one;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
      ),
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
              //> kind
              // Row(
              //   spacing: spaceBetween,
              //   children: [
              //     Text('نوع : ', style: textTheme.bodyLarge?.copyWith(color: colors.onSurface)),
              //     SegmentedButton(
              //       segments: [
              //         ButtonSegment<KindSegment>(
              //           value: KindSegment.one,
              //           icon: Icon(Icons.add),
              //           label: Text('one'),
              //         ),
              //         ButtonSegment<KindSegment>(
              //           value: KindSegment.two,
              //           icon: Icon(Icons.abc),
              //           label: Text('two'),
              //         ),
              //       ],
              //       selected: <KindSegment>{selectedKind},
              //       onSelectionChanged: (select) {
              //         selectedKind = select.first;
              //       },
              //     ),
              //   ],
              // ),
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
          final product = ProductModel(
            name: nameController.text,
            series: seriesController.text,
            description: descController.text,
            createdAt: DateTime.now(),
          );
          if (nameController.text.isNotEmpty) {
            await ref.read(addProductProvider(product).future);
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

enum KindSegment { one, two }
