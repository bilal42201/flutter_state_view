import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_state_view/src/utils/empty_detection.dart';

void main() {
  group('isDataEmpty', () {
    test('null is empty', () {
      expect(isDataEmpty(null), isTrue);
    });

    test('empty collections and strings', () {
      expect(isDataEmpty(''), isTrue);
      expect(isDataEmpty(<int>[]), isTrue);
      expect(isDataEmpty(<String, int>{}), isTrue);
      expect(isDataEmpty(<int>{}), isTrue);
    });

    test('non-empty values', () {
      expect(isDataEmpty('a'), isFalse);
      expect(isDataEmpty([1]), isFalse);
      expect(isDataEmpty({'k': 1}), isFalse);
      expect(isDataEmpty(42), isFalse);
    });
  });
}
