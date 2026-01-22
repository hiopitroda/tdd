void main(List<String> arguments) {
  print('Hello world!');
}

class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;
    return int.parse(numbers);
  }
}