void main(List<String> arguments) {
  print('Hello world!');

  final calc = StringCalculator();

  print(calc.add("")); // 0
  print(calc.add("1,2,3")); // 6
  print(calc.add("//;\n1;2")); // 3
  print(calc.add("2,1005")); // 2 (1005 is ignored)
}

/// A calculator that adds numbers from a string input.
///
/// This class implements the String Calculator Kata using
/// Test-Driven Development (TDD).
///
/// ### Supported Features
/// - Default delimiters: comma (`,`) and newline (`\n`)
/// - Custom delimiters using `//<delimiter>\n` syntax
/// - Multiple and multi-character delimiters
/// - Ignores numbers greater than 1000
/// - Ignores empty values between delimiters
/// - Throws exceptions for negative or invalid numbers
class StringCalculator {
  /// Adds numbers from the given string and returns their sum.
  ///
  /// The input string may contain numbers separated by commas,
  /// newlines, or custom delimiters defined at the beginning
  /// of the string.
  ///
  /// ### Custom Delimiter Format
  /// ```text
  /// //<delimiter>\n<numbers>
  /// ```
  ///
  /// Multiple or multi-character delimiters are also supported:
  ///
  /// ```text
  /// //[***][%]\n1***2%3
  /// ```
  ///
  /// ### Parameters
  /// - [numbers]: A string containing numbers separated by valid delimiters.
  ///
  /// ### Returns
  /// - The sum of all valid numbers less than or equal to 1000.
  ///
  /// ### Throws
  /// - [Exception] if one or more negative numbers are present.
  /// - [Exception] if an invalid number is encountered.
  ///
  /// ### Examples
  /// ```dart
  /// add('');              // returns 0
  /// add('1,2,3');         // returns 6
  /// add('//;\n1;2');      // returns 3
  /// add('2,1005');        // returns 2
  /// ```
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    final delimiter = _extractDelimiter(numbers);
    final numbersPart = _removeDelimiterHeader(numbers);

    final tokens = numbersPart
        .split(delimiter)
        .where((token) => token.isNotEmpty)
        .toList();

    final parsedNumbers = tokens
        .map(_parseInt)
        .where((value) => value <= 1000)
        .toList();

    _throwIfNegative(parsedNumbers);

    return parsedNumbers.isEmpty
        ? 0
        : parsedNumbers.reduce((a, b) => a + b);
  }

  /// Extracts the delimiter definition from the input string.
  ///
  /// If no custom delimiter is defined, this method returns
  /// a regular expression matching commas and newline characters.
  ///
  /// Supports:
  /// - Single custom delimiter (e.g. `//;\n`)
  /// - Multiple or multi-character delimiters (e.g. `//[***][%]\n`)
  RegExp _extractDelimiter(String input) {
    if (!input.startsWith('//')) {
      return RegExp(r'[,\n]');
    }

    final header = input.split('\n').first;
    final matches = RegExp(r'\[(.*?)\]').allMatches(header);

    if (matches.isNotEmpty) {
      final pattern = matches
          .map((m) => RegExp.escape(m.group(1)!))
          .join('|');
      return RegExp(pattern);
    }

    return RegExp(RegExp.escape(header.substring(2)));
  }

  /// Removes the delimiter definition header from the input string.
  ///
  /// Returns only the part of the string that contains numbers.
  String _removeDelimiterHeader(String input) {
    if (!input.startsWith('//')) return input;
    return input.split('\n').skip(1).join('\n');
  }

  /// Parses a numeric string into an integer.
  ///
  /// Throws an [Exception] if the token cannot be parsed
  /// into a valid integer.
  int _parseInt(String token) {
    final value = int.tryParse(token);
    if (value == null) {
      throw Exception('Invalid number: $token');
    }
    return value;
  }

  /// Throws an exception if negative numbers are found.
  ///
  /// The exception message lists all negative values encountered.
  void _throwIfNegative(List<int> numbers) {
    final negatives = numbers.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception(
        'negative numbers not allowed ${negatives.join(',')}',
      );
    }
  }
}
