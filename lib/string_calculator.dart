void main(List<String> arguments) {
  print('Hello world!');

  final calc = StringCalculator();

  print(calc.add("")); // 0
  print(calc.add("1,2,3")); // 6
  print(calc.add("//;\n1;2")); // 3
  print(calc.add("2,1005")); // 2 (1005 is ignored)
}

class StringCalculator {
  int add(String input) {
    if (input.isEmpty) return 0;

    final delimiter = _extractDelimiter(input);
    final numbersPart = _removeDelimiterHeader(input);

    final tokens = numbersPart
        .split(delimiter)
        .where((token) => token.isNotEmpty)
        .toList();

    final numbers = tokens.map(_parseInt).where((n) => n <= 1000).toList();

    _throwIfNegative(numbers);

    return numbers.isEmpty ? 0 : numbers.reduce((sum, value) => sum + value);
  }

  // ─────────────────────────────────────────────────────────────
  // Parsing & Validation
  // ─────────────────────────────────────────────────────────────

  int _parseInt(String token) {
    final value = int.tryParse(token);
    if (value == null) {
      throw Exception('Invalid number: $token');
    }
    return value;
  }

  void _throwIfNegative(List<int> numbers) {
    final negatives = numbers.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception(
        'negative numbers not allowed ${negatives.join(',')}',
      );
    }
  }

  // ─────────────────────────────────────────────────────────────
  // Delimiter handling
  // ─────────────────────────────────────────────────────────────

  RegExp _extractDelimiter(String input) {
    if (!input.startsWith('//')) {
      return RegExp(r'[,\n]');
    }

    final header = input.split('\n').first;

    final matches = RegExp(r'\[(.*?)\]').allMatches(header);
    if (matches.isNotEmpty) {
      final pattern = matches.map((m) => RegExp.escape(m.group(1)!)).join('|');
      return RegExp(pattern);
    }

    return RegExp(RegExp.escape(header.substring(2)));
  }

  String _removeDelimiterHeader(String input) {
    if (!input.startsWith('//')) return input;
    return input.split('\n').skip(1).join('\n');
  }
}
