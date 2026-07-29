import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_state_view/flutter_state_view.dart';

void main() {
  group('StateController', () {
    late StateController<String> controller;

    setUp(() {
      controller = StateController<String>();
    });

    tearDown(() {
      controller.dispose();
    });

    test('initial idle', () {
      expect(controller.state, ViewState.idle);
      expect(controller.value.state, ViewState.idle);
    });

    test('transitions', () {
      controller.loading();
      expect(controller.state, ViewState.loading);

      controller.success('ok');
      expect(controller.state, ViewState.success);
      expect(controller.data, 'ok');
      expect(controller.value.error, isNull);

      controller.empty();
      expect(controller.state, ViewState.empty);

      controller.error('fail');
      expect(controller.state, ViewState.error);
      expect(controller.failure, 'fail');
      expect(controller.value.error, 'fail');

      controller.idle();
      expect(controller.state, ViewState.idle);
    });

    test('notifies ValueListenable listeners', () {
      var count = 0;
      controller.addListener(() => count++);
      controller.loading();
      controller.success('x');
      expect(count, 2);
    });
  });
}
