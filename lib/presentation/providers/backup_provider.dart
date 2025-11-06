import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers/database_provider.dart';
import '../../services/backup/excel_export_service.dart';
import '../../services/backup/excel_import_service.dart';

final exportExcelProvider = FutureProvider.autoDispose<File>((ref) async {
  final db = ref.watch(databaseProvider);
  final service = ExcelExportService(db);
  final file = await service.exportToExcel();
  return file;
});

final importExcelProvider = FutureProvider.autoDispose<void>((ref) async {
  final db = ref.watch(databaseProvider);
  final service = ExcelImportService();
  await service.importFromExcel(db);
});
