import 'package:flutter_test/flutter_test.dart';
import 'package:state_view/state_view.dart';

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
    });

    test('transitions', () {
      controller.loading();
      expect(controller.state, ViewState.loading);

      controller.success('ok');
      expect(controller.state, ViewState.success);
      expect(controller.data, 'ok');

      controller.empty();
      expect(controller.state, ViewState.empty);

      controller.error('fail');
      expect(controller.state, ViewState.error);
      expect(controller.failure, 'fail');

      controller.idle();
      expect(controller.state, ViewState.idle);
    });

    test('notifies listeners', () {
      var count = 0;
      controller.addListener(() => count++);
      controller.loading();
      controller.success('x');
      expect(count, 2);
    });
  });
}
