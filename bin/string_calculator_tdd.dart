void main(List<String> arguments) {
  print('Hello world!');
}

class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    // Default delimiter
    RegExp delimiter = RegExp(r'[,\n]');

    // Check for custom delimiter
    if (numbers.startsWith('//')) {
      final parts = numbers.split('\n');
      final customDelimiter = parts.first.substring(2);
      numbers = parts.sublist(1).join('\n');

      delimiter = RegExp(RegExp.escape(customDelimiter));
    }

    return numbers
        .split(delimiter)
        .map((n) => int.parse(n))
        .reduce((a, b) => a + b);
  }
}
