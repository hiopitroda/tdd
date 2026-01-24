void main(List<String> arguments) {
  print('Hello world!');

  final calc = StringCalculator();

  print(calc.add(""));              // 0
  print(calc.add("1,2,3"));         // 6
  print(calc.add("//;\n1;2"));      // 3
  print(calc.add("2,1005"));        // 2 (1005 is ignored)
}

class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    final delimiter = _parseDelimiter(numbers);
    numbers = _removeDelimiterHeader(numbers);

    final nums = numbers
        .split(delimiter)
        .map((n) => int.parse(n))
        .where((n) => n <= 1000)
        .toList();

    final negativeNumbers = nums.where((n) => n < 0).toList();
    if (negativeNumbers.isNotEmpty) {
      throw Exception(
        'negative numbers not allowed ${negativeNumbers.join(',')}',
      );
    }

    return nums.isEmpty ? 0 : nums.reduce((a, b) => a + b);
  }

  RegExp _parseDelimiter(String numbers) {
    if (!numbers.startsWith('//')) {
      return RegExp(r'[,\n]');
    }

    final header = numbers.split('\n').first;

    final matches = RegExp(r'\[(.*?)\]').allMatches(header);
    if (matches.isNotEmpty) {
      final delimiters = matches
          .map((m) => RegExp.escape(m.group(1)!))
          .join('|');
      return RegExp(delimiters);
    }

    final customDelimiter = header.substring(2);
    return RegExp(RegExp.escape(customDelimiter));
  }

  String _removeDelimiterHeader(String numbers) {
    if (!numbers.startsWith('//')) return numbers;

    final parts = numbers.split('\n');
    return parts.sublist(1).join('\n');
  }
}
