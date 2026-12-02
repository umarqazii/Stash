import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:stash/main.dart';

Finder _labeledField(String label) {
  return find.ancestor(
    of: find.text(label),
    matching: find.byType(TextFormField),
  );
}

final Finder _accountField = find.widgetWithText(TextField, 'Account');
final Finder _amountField = find.widgetWithText(TextField, 'Amount');

Future<void> _enterField(
  WidgetTester tester,
  Finder field,
  String value,
) async {
  await tester.ensureVisible(field);
  await tester.enterText(field, value);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('WishlistApp smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const WishlistApp());
    await tester.pumpAndSettle();

    expect(find.text('Stash'), findsOneWidget);
  });

  testWidgets('inline account allocations can be added and removed', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WishlistApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Add item'));
    await tester.pumpAndSettle();

    await _enterField(tester, _accountField, 'HBL');
    await tester.tap(find.byTooltip('Add account'));
    await tester.pumpAndSettle();

    expect(find.text('HBL'), findsOneWidget);

    final remove = find.byTooltip('Remove account');
    await tester.ensureVisible(remove);
    await tester.tap(remove);
    await tester.pumpAndSettle();

    expect(find.text('HBL'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('saving an item shows it on the wishlist', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WishlistApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Add item'));
    await tester.pumpAndSettle();

    await tester.enterText(_labeledField('Item name'), 'Headphones');
    await tester.enterText(_labeledField('Target price (Rs.)'), '85000');

    await _enterField(tester, _accountField, 'Cash');
    await _enterField(tester, _amountField, '1500');
    await _enterField(tester, _amountField, '1,500.25');
    expect(find.text('85,000'), findsWidgets);
    expect(find.text('1,500'), findsOneWidget);
    expect(find.text('1,500.25'), findsNothing);

    final save = find.widgetWithText(FilledButton, 'Save item');
    await tester.ensureVisible(save);
    await tester.tap(save);
    await tester.pumpAndSettle();

    expect(find.text('Headphones'), findsOneWidget);
    expect(find.text('Rs. 1,500 saved · Rs. 83,500 left'), findsOneWidget);
    await tester.tap(find.text('Headphones'));
    await tester.pumpAndSettle();
    expect(find.text('1,500'), findsOneWidget);
    expect(find.text('85,000'), findsWidgets);
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();

    final menu = find.byTooltip('Item options');
    await tester.ensureVisible(menu);
    await tester.tap(menu);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mark as purchased'));
    await tester.pumpAndSettle();

    expect(find.text('You’re all caught up'), findsOneWidget);
    expect(find.text('Purchased'), findsWidgets);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('wishlist_items'), contains('"isPurchased":true'));
    expect(tester.takeException(), isNull);
  });
}
