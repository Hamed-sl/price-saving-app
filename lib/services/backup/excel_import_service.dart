import 'dart:developer';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:excel/excel.dart';
import 'package:file_picker/file_picker.dart';

import '../../data/database/database.dart';

class ExcelImportService {

  Future<void> importFromExcel(Database db) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['xlsx'],
    );

    if (result == null) return;

    final file = File(result.files.single.path!);
    final bytes = file.readAsBytesSync();
    final excel = Excel.decodeBytes(bytes);

    final sheet = excel['Products'];

    for (var i=1; i<sheet.maxRows; i++) {
      final row = sheet.row(i);

      final product = ProductsCompanion.insert(
        name: row[1]?.value.toString() ?? '',
        series: Value(row[2]?.value?.toString()),
        picture: Value(row[3]?.value?.toString()),
        description: Value(row[4]?.value.toString()),
        createdAt: Value(DateTime.tryParse(row[5]?.value.toString() ?? '') ?? DateTime.now()),
        updatedAt: Value(DateTime.tryParse(row[6]?.value.toString() ?? '') ?? DateTime.now()),
      );

      final productId = await db.productDao.insertProduct(product);

      // price column exist
      if (row.length > 10) {
        final price = ProductPricesCompanion.insert(
          productId: productId,
          buyPrice: Value(int.tryParse(row[9]?.value.toString() ?? '0')),
          sellPrice1: Value(int.tryParse(row[10]?.value.toString() ?? '0')),
          sellPrice2: Value(int.tryParse(row[11]?.value.toString() ?? '0')),
          sellPrice3: Value(int.tryParse(row[12]?.value.toString() ?? '0')),
          consumerPrice: Value(int.tryParse(row[13]?.value.toString() ?? '0')),
          descBuy: Value(row[14]?.value.toString()),
          descSell1: Value(row[15]?.value.toString()),
          createdAt: Value(DateTime.tryParse(row[16]?.value.toString() ?? '') ?? DateTime.now()),
          updatedAt: Value(DateTime.tryParse(row[17]?.value.toString() ?? '') ?? DateTime.now()),
        );
        await db.productPriceDao.insertPrice(price);
      }
    }
    log('Imported successfully');
  }
}