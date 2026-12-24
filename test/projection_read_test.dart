import 'package:flutter_test/flutter_test.dart';
import 'package:stash/finance/projection/projection_records.dart';
import 'package:stash/finance/projection/projection_store.dart';

void main() {
  test('synced whole amounts can be encoded as integers or decimals', () {
    for (final amount in [5000, 5000.0]) {
      final item = ProjectionItem.fromJson('default_0', {
        'category': 'necessities',
        'description': 'Ammi',
        'amount': amount,
        'done': false,
      });
      expect(item.amount, 5000);
      expect(item.category, ProjectionCategory.necessities);
      expect(item.done, isFalse);
    }
  });

  test('invalid amounts surface without being silently rounded', () {
    for (final amount in [5000.5, -1, double.infinity, '5000', null]) {
      expect(
        () => ProjectionItem.fromJson('test', {
          'category': 'necessities',
          'description': 'Test',
          'amount': amount,
          'done': false,
        }),
        throwsFormatException,
      );
    }
  });
}
