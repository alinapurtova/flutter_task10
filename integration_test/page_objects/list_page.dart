import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

import 'base_page.dart';

class ListPage extends BasePage {
  ListPage(super.tester);

  final listFinder = find.byType(Scrollable);

  Finder item(int index) => find.byKey(Key('item_${index}_text'));

  Future<void> scrollToItem(int index) async {
    await scrollUntilVisible(
      item: item(index),
      scrollable: listFinder,
    );
  }

  bool isItemVisible(int index) {
    return isVisible(item(index));
  }
}
