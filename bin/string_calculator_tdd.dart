void main(List<String> arguments) {
  print('Hello world!');
}

class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    return numbers
        .split(',')
        .map((n) => int.parse(n))
        .reduce((a, b) => a + b);
  }
}