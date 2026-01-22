
import 'package:test/test.dart';

import '../bin/string_calculator_tdd.dart';

void main() {
  test('empty string returns 0', () {
    final calc = StringCalculator();
    expect(calc.add(''), 0);
  });

}