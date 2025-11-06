import 'package:intl/intl.dart';

extension ThousandSeparated on String {
  String withThousands({bool persian = false}) {
    final formatter = NumberFormat.decimalPattern(persian ? 'fa' : 'en');
    return replaceAllMapped(RegExp(r'\d+'), (m) {
      return formatter.format(int.parse(m.group(0)!));
    });
  }
}
