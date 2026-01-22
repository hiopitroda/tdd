void main(List<String> arguments) {
  print('Hello world!');
}

class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    RegExp delimiter = RegExp(r'[,\n]');

    if (numbers.startsWith('//')) {
      final parts = numbers.split('\n');
      final header = parts.first;
      numbers = parts.sublist(1).join('\n');

      // Get all delimiters inside [ ]
      final matches = RegExp(r'\[(.*?)\]').allMatches(header);

      if (matches.isNotEmpty) {
        final delimiters = matches
            .map((m) => RegExp.escape(m.group(1)!))
            .join('|');

        delimiter = RegExp(delimiters);
      } else {
        final customDelimiter = header.substring(2);
        delimiter = RegExp(RegExp.escape(customDelimiter));
      }
    }

    final nums = numbers
        .split(delimiter)
        .map((n) => int.parse(n))
        .where((n) => n <= 1000)
        .toList();

    final negativeNumbers = nums.where((n) => n < 0).toList();
    if (negativeNumbers.isNotEmpty) {
      throw Exception('Negatives not allowed: $negativeNumbers');
    }

    return nums.isEmpty ? 0 : nums.reduce((a, b) => a + b);
  }
}
