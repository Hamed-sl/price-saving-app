import 'dart:developer';
import 'dart:io';

import 'package:excel/excel.dart';
import 'package:path_provider/path_provider.dart';

import '../../data/database/database.dart';

class ExcelExportService {
  final Database db;

  ExcelExportService(this.db);

  Future<File> exportToExcel() async {
    final products = await db.productDao.getAllProductsWithPrice();

    if (products.isEmpty) {
      throw Exception('No data found to export!');
    }

    final excel = Excel.createExcel();
    final sheet = excel['Products'];
    excel.delete('Sheet1');

    final headers = [
      'Product ID',
      'Product Name',
      'Product Series',
      'Product Picture',
      'Product Description',
      'Product Created At',
      'Product Updated At',

      'Price ID',
      'Price ProductId',
      'Price Buy',
      'Price Sell1',
      'Price Sell2',
      'Price Sell3',
      'Price Consumer',
      'Price Description Buy',
      'Price Description Sell',
      'Price Created At',
      'Price Updated At',
    ];

    for (var i=0; i < headers.length; i++) {
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0))
          .value = TextCellValue(headers[i]);
    }

    for (var i=0; i < products.length; i++) {
      final product = products[i].product;
      final price = products[i].price;

      final row = [
        //product
        IntCellValue(product.id),
        TextCellValue(product.name),
        TextCellValue(product.series ?? ''),
        TextCellValue(product.picture ?? ''),
        TextCellValue(product.description ?? ''),
        TextCellValue(product.createdAt.toString() ?? ''),
        TextCellValue(product.updatedAt.toString() ?? ''),
        // price
        IntCellValue(price?.id ?? 0),
        IntCellValue(price?.productId ?? 0),
        IntCellValue(price?.buyPrice ?? 0),
        IntCellValue(price?.sellPrice1 ?? 0),
        IntCellValue(price?.sellPrice2 ?? 0),
        IntCellValue(price?.sellPrice3 ?? 0),
        IntCellValue(price?.consumerPrice ?? 0),
        TextCellValue(price?.descBuy ?? ''),
        TextCellValue(price?.descSell1 ?? ''),
        TextCellValue(price?.createdAt.toString() ?? ''),
        TextCellValue(price?.updatedAt.toString() ?? ''),
      ];
      
      for (var j=0; j < row.length; j++) {
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: j, rowIndex: i + 1 ))
            .value = row[j];
      }
    }


    // final dir = await getDownloadsDirectory();
    final dir = await getDocumentPath();
    final datetime = DateTime.now();
    final filePath = '${dir.path}/prices_export${datetime.year}${datetime.month}${datetime.day}${datetime.hour}${datetime.minute}${datetime.second}.xlsx';
    log('exported successfully in : ${dir.path} ');

    final filesBytes = excel.encode();
    if (filesBytes == null) {
      throw Exception('Excel encoding failed');
    }

    final file = File(filePath)
    ..createSync(recursive: true)
    ..writeAsBytesSync(filesBytes);

    return file;
  }

  Future<Directory> getDocumentPath() async {
    if (Platform.isAndroid) {
      final Directory? externalDir = await getExternalStorageDirectory();
      if (externalDir != null) {
        final docPath = Directory('${externalDir.parent.parent.parent.parent.path}/Documents');
        if (await docPath.exists()) return docPath;
      }
    } else {
      final Directory docPath = await getApplicationDocumentsDirectory();
      if (await docPath.exists()) return docPath;
    }
    throw Exception('Unable to get document path');
  }

}
