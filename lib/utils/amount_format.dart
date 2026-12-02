import 'package:flutter/services.dart';

final _amountPattern = RegExp(r'^\d+$');
final _thousands = RegExp(r'\B(?=(?:\d{3})+$)');

String _withoutGrouping(String text) => text.replaceAll(',', '');

double? parseAmount(String text) {
  final digits = _withoutGrouping(text.trim());
  return _amountPattern.hasMatch(digits) ? double.tryParse(digits) : null;
}

String _groupAmount(String text) =>
    text.replaceAllMapped(_thousands, (_) => ',');

String formatAmount(double value) => _groupAmount(value.toStringAsFixed(0));

String formatRupees(double value) => 'Rs. ${formatAmount(value)}';

class AmountInputFormatter extends TextInputFormatter {
  const AmountInputFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (!newValue.composing.isCollapsed) return newValue;

    final raw = _withoutGrouping(newValue.text);
    if (raw.isNotEmpty && !_amountPattern.hasMatch(raw)) return oldValue;
    final grouped = _groupAmount(raw);
    if (grouped == newValue.text) return newValue;

    int groupedOffset(int offset) {
      if (offset < 0) return -1;
      final count = _withoutGrouping(newValue.text.substring(0, offset)).length;
      var index = 0;
      var remaining = count;
      while (remaining > 0 && index < grouped.length) {
        if (grouped[index++] != ',') remaining--;
      }
      if (index < grouped.length &&
          grouped[index] == ',' &&
          grouped == oldValue.text &&
          offset == oldValue.selection.extentOffset) {
        return index + 1;
      }
      return index;
    }

    return TextEditingValue(
      text: grouped,
      selection: TextSelection(
        baseOffset: groupedOffset(newValue.selection.baseOffset),
        extentOffset: groupedOffset(newValue.selection.extentOffset),
      ),
    );
  }
}
