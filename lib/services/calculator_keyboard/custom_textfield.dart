import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'custom_keyboard.dart';
import 'keyboard_provider.dart';

class CustomTextField extends ConsumerStatefulWidget {
  final String label;
  final TextEditingController controller;
  final TextDirection textDirection;
  final Color color;
  final FocusNode focusNode;
  const CustomTextField({
    super.key,
    required this.label,
    required this.controller,
    this.textDirection = TextDirection.ltr,
    this.color = Colors.black,
    required this.focusNode,
  });

  @override
  ConsumerState createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends ConsumerState<CustomTextField> {

  void _showKeyboard(BuildContext context, TextEditingController ctl) {
    ref.read(activeControllerProvider.notifier).state = ctl;
    ref.read(keyboardVisibleProvider.notifier).state = true;

    Future.microtask(() {
      showModalBottomSheet(
        context: context,
        requestFocus: false,
        isScrollControlled: true,
        barrierColor: Colors.transparent,
        builder: (_) => const CustomKeyboard(),
      ).whenComplete(() {
        FocusScope.of(context).unfocus();
        ref.read(activeControllerProvider.notifier).state = null;
        ref.read(keyboardVisibleProvider.notifier).state = false;
      });
    },);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: TextField(
        controller: widget.controller,
        readOnly: true,
        showCursor: ref.watch(activeControllerProvider) == widget.controller,
        enableInteractiveSelection: false,
        style: textTheme.bodyLarge!.apply(color: widget.color, fontSizeFactor: 1.2, fontWeightDelta: 3,),
        textDirection: widget.textDirection,
        decoration: InputDecoration(
          border: OutlineInputBorder(borderSide: BorderSide(color: widget.color)),
        ),
        onTap: () => {
          widget.focusNode.requestFocus(),
          _showKeyboard(context, widget.controller)
        },
      ),
    );
  }
}
