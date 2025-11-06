import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/backup_provider.dart';
import '../providers/product_list_provider.dart';

class BackupPage extends ConsumerWidget {
  const BackupPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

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
        child: Column(
          textDirection: TextDirection.rtl,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          spacing: 50.0,
          children: [
            SizedBox(height: 20.0),
            //> excel export
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton.icon(
                  onPressed: () async {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'در حال ذخیره شدن...',
                          style: textTheme.bodySmall!.apply(color: Colors.white),
                          textDirection: TextDirection.rtl,
                        ),
                        duration: Duration(seconds: 2),
                      ),
                    );
                    final file = await ref.read(exportExcelProvider.future);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'ذخیره شد در: ${file.path}',
                          style: textTheme.bodySmall!.apply(color: Colors.white),
                          textDirection: TextDirection.rtl,
                        ),
                      ),
                    );
                  },
                  label: Text(
                    'خروجی اکسل',
                    style: textTheme.bodyMedium!.apply(color: colors.onPrimaryContainer),
                  ),
                  icon: Icon(Icons.file_open_rounded),
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(colors.primaryContainer),
                    foregroundColor: WidgetStatePropertyAll(colors.onPrimaryContainer),
                    minimumSize: WidgetStatePropertyAll(Size(50.0, 50.0)),
                  ),
                ),
              ],
            ),
            //> excel import
            SizedBox(
              child: TextButton.icon(
                onPressed: () async {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'در حال وارد کردن اطلاعات...',
                        style: textTheme.bodySmall!.apply(color: Colors.white),
                        textDirection: TextDirection.rtl,
                      ),
                      duration: Duration(seconds: 4),
                    ),
                  );
                  ref
                      .read(importExcelProvider.future)
                      .whenComplete(() {
                        ref.invalidate(searchProductsWithPriceProvider);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'اطلاعات وارد شد',
                              style: textTheme.bodySmall!.apply(color: Colors.white),
                              textDirection: TextDirection.rtl,
                            ),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      });

                },
                label: Text(
                  'ورودی اکسل',
                  style: textTheme.bodyMedium!.apply(color: colors.onSecondaryContainer),
                ),
                icon: Icon(Icons.import_contacts_rounded),
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(colors.secondaryContainer),
                  foregroundColor: WidgetStatePropertyAll(colors.onSecondaryContainer),
                  minimumSize: WidgetStatePropertyAll(Size(50.0, 50.0)),
                ),
              ),
            ),
            //> db backup
            SizedBox(
              child: TextButton.icon(
                onPressed: null,
                label: Text(
                  'پشتیبان‌گیری دیتابیس',
                  style: textTheme.bodyMedium!.apply(color: colors.onPrimaryContainer),
                ),
                icon: Icon(Icons.dataset_rounded),
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Colors.blueGrey), //colors.primaryContainer
                  foregroundColor: WidgetStatePropertyAll(colors.onPrimaryContainer),
                  minimumSize: WidgetStatePropertyAll(Size(50.0, 50.0)),
                ),
              ),
            ),
            //> db restore
            SizedBox(
              child: TextButton.icon(
                onPressed: null,
                label: Text(
                  'بازیابی دیتابیس',
                  style: textTheme.bodyMedium!.apply(color: colors.onSecondaryContainer),
                ),
                icon: Icon(Icons.restore_rounded),
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Colors.blueGrey), //colors.secondaryContainer
                  foregroundColor: WidgetStatePropertyAll(colors.onSecondaryContainer),
                  minimumSize: WidgetStatePropertyAll(Size(50.0, 50.0)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
