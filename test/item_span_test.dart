import 'package:flutter_test/flutter_test.dart';
import 'package:smart_text_flutter/src/models/item_span.dart';

void main() {
  group('ItemSpan equality', () {
    const first = ItemSpan(
      text: 'hello@gmail.com',
      rawValue: 'hello@gmail.com',
      type: ItemSpanType.email,
    );

    test('returns false when compared with a different type', () {
      const Object firstAsObject = first;
      expect(firstAsObject == 'Hello', isFalse);
    });

    test('two objects with the same properties are equal', () {
      const second = ItemSpan(
        text: 'hello@gmail.com',
        rawValue: 'hello@gmail.com',
        type: ItemSpanType.email,
      );

      expect(first == second, isTrue);
      expect(first.hashCode, second.hashCode);
    });

    test('objects with different rawValue are not equal', () {
      const second = ItemSpan(
        text: 'hello@gmail.com',
        rawValue: 'other@gmail.com',
        type: ItemSpanType.email,
      );

      expect(first == second, isFalse);
    });
  });
}
