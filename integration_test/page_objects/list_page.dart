import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

class ListPage {
  final listView = find.byKey(const Key('long_list'));
  final listFinder = find.byType(Scrollable);

  Finder item(int index) => find.byKey(Key('item_${index}_text'));

  Future<void> scrollToItem(WidgetTester tester, int index) async {
    await tester.scrollUntilVisible(
      item(index),
      300.0,
      scrollable: listFinder,
    );
    await tester.pumpAndSettle();
  }

  Future<bool> isItemVisible(WidgetTester tester, int index) async {
    return tester.any(item(index));
  }
}
