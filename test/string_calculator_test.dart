import 'package:string_calculator_tdd/string_calculator.dart';
import 'package:test/test.dart';

void main() {
  late StringCalculator calc;

  setUp(() {
    calc = StringCalculator();
  });

  test('empty string returns 0', () {
    expect(calc.add(''), 0);
  });

  test('ignores empty values between delimiters', () {
    expect(calc.add('1,,3'), equals(4));
    expect(calc.add(',1,2,'), equals(3));
  });

  test('single number returns itself', () {
    expect(calc.add('5'), 5);
  });

  test('two numbers return sum', () {
    expect(calc.add('1,2'), 3);
  });

  test('multiple numbers return sum', () {
    expect(calc.add('1,2,3,4'), 10);
  });

  test('newline as delimiter', () {
    expect(calc.add('1\n2,3'), 6);
  });

  test('custom delimiter syntax', () {
    expect(calc.add('//;\n1;2'), 3);
  });

  test('throws exception for negative numbers', () {
    expect(() => calc.add('1,-2,3'), throwsException);
  });

  test('throws exception with all negatives listed', () {
    expect(
          () => calc.add('1,-2,-3'),
      throwsA(predicate((e) =>
      e is Exception &&
          e.toString().contains('negative numbers not allowed') &&
          e.toString().contains('-2') &&
          e.toString().contains('-3')
      )),
    );
  });

  test('exception message format is correct', () {
    expect(
          () => calc.add('-1,2,-3'),
      throwsA(predicate((e) =>
          e.toString().contains('negative numbers not allowed -1,-3')
      )),
    );
  });

  test('numbers greater than 1000 are ignored', () {
    expect(calc.add('2,1001'), 2);
  });

  test('multi-character delimiter', () {
    expect(calc.add('//[***]\n1***2***3'), 6);
  });

  test('multiple delimiters', () {
    expect(calc.add('//[*][%]\n1*2%3'), 6);
  });

}
