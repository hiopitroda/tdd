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

    final nums = numbers
        .split(delimiter)
        .map((n) => int.parse(n))
        .where((n) => n <= 1000)   // 🚫 ignore > 1000
        .toList();

    // 🚫 Throw exception if any number is negative
    final negativeNumbers = nums.where((n) => n < 0).toList();
    if (negativeNumbers.isNotEmpty) {
      throw Exception('Negatives not allowed: $negativeNumbers');
    }

    return nums.isEmpty ? 0 : nums.reduce((a, b) => a + b);
  }
}
