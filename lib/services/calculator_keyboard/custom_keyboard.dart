import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'keyboard_provider.dart';

class CustomKeyboard extends ConsumerWidget {
  const CustomKeyboard({super.key});

  String formatWithThousandsSeparator(String input) {
    if (input.isEmpty) return '';
    final digits = input.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return '';
    final number = int.parse(digits);
    final formatter = NumberFormat('#,###');
    return formatter.format(number);
  }
  void _insertText(WidgetRef ref, String text) {
    final ctl = ref.read(activeControllerProvider);
    if (ctl == null) return;

    // selector without thousands formatter
    // final old = ctl.text;
    // final sel = ctl.selection;
    // final start = sel.start >= 0 ? sel.start : old.length;
    // final end = sel.end >= 0 ? sel.end : old.length;
    // final newText = old.replaceRange(start, end, text);
    // final newOffset = start + text.length;

    final old = ctl.text;
    final plainOld = old.replaceAll(',', '');
    final newPlain = plainOld + text;
    final formatted = formatWithThousandsSeparator(newPlain);

    ctl.value = TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
  void _backspace(WidgetRef ref) {
    final ctl = ref.read(activeControllerProvider);
    if (ctl == null) return;

    final old = ctl.text;

    final digits = old.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return;
    final newDigits = digits.substring(0, digits.length - 1);
    final formatted = formatWithThousandsSeparator(newDigits);
    ctl.value = TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );

    // selector without thousands formatter
    // final sel = ctl.selection;
    // var start = sel.start;
    // var end = sel.end;
    // if (start < 0 || end < 0) {
    //   start = end = old.length;
    // }
    // if (start != end) {
    //   final newText = old.replaceRange(start, end, '');
    //   ctl.value = TextEditingValue(
    //     text: newText,
    //     selection: TextSelection.collapsed(offset: start),
    //   );
    //   return;
    // }
    // if (start == 0) return;
    // final prev = start - 1;
    // final newText = old.replaceRange(prev, end, '');
    // ctl.value = TextEditingValue(
    //   text: newText,
    //   selection: TextSelection.collapsed(offset: prev),
    // );


  }

  void _clearAll(WidgetRef ref) {
    final ctl = ref.read(activeControllerProvider);
    ctl?.clear();
  }


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const keys = ['1', '2', '3', '4', '5', '6', '7', '8', '9', '0', '00', '000'];

    final height = MediaQuery.of(context).size.height * 0.42;
    final colors = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: () {},
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
          boxShadow: const [BoxShadow(blurRadius: 4, color: Colors.black54,spreadRadius: 1.0)],
        ),
        child: Column(
          children: [
            // header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  ElevatedButton(
                    onPressed: () => {
                      Navigator.pop(context),
                      ref.read(keyboardVisibleProvider.notifier).state = false,
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      elevation: 1,
                      backgroundColor: Colors.green,
                      minimumSize: Size(80, 50),
                    ),
                    child: Icon(Icons.check, color: Colors.white, size: 26.0),
                  ),
                  const Spacer(),

                  ElevatedButton(
                    onPressed: () => _clearAll(ref),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      elevation: 1,
                      backgroundColor: Colors.orange,
                      minimumSize: Size(80, 50),
                    ),
                    child: Text(
                      'AC',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  SizedBox(width: 10.0),

                  ElevatedButton(
                    onPressed: () => _backspace(ref),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      elevation: 1,
                      backgroundColor: Colors.blueGrey,
                      minimumSize: Size(100, 50),
                    ),
                    child: Icon(Icons.backspace_outlined, color: Colors.white, size: 26.0),
                  ),


                ],
              ),
            ),

            // grid keys
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: GridView.builder(
                  itemCount: keys.length,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    childAspectRatio: 2.0,
                  ),
                  itemBuilder: (context, i) {
                    final label = keys[i];
                    return ElevatedButton(
                      onPressed: () => _insertText(ref, label),
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        elevation: 2,
                        overlayColor: Colors.white,
                        shadowColor: Colors.blue,
                        backgroundColor: Colors.black54,
                      ),
                      child: Text(
                        label,
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: Colors.white),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}