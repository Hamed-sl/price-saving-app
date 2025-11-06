import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final activeControllerProvider = StateProvider<TextEditingController?>((ref) => null);

final keyboardVisibleProvider = StateProvider<bool>((ref) => false);
