# String Calculator – TDD Kata (Dart)

This repository contains a robust implementation of the **String Calculator Kata** using **Test-Driven Development (TDD)** in Dart. The project follows the incremental coding approach to solve string parsing and mathematical logic.

---

## 📌 Project Overview

The `StringCalculator` class provides a flexible `add` method capable of processing strings with various delimiters, handling edge cases, and enforcing specific mathematical constraints.

This implementation was built strictly following the **Red → Green → Refactor** cycle, ensuring that every feature is backed by a unit test.

---

## 🧪 What is TDD?

**Test-Driven Development (TDD)** is the heart of this project:
1.  **Red:** Write a failing test for a new requirement.
2.  **Green:** Write just enough code to make the test pass.
3.  **Refactor:** Clean up the implementation while ensuring tests stay green.


This process ensures:

- High test coverage
- Clean, maintainable code
- Confidence in refactoring

---

## 🚀 Supported Features

Based on the implemented test suite, the calculator handles the following:

| Feature | Input Example | Result |
| :--- | :--- | :--- |
| **Empty String** | `""` | `0` |
| **Single Number** | `"5"` | `5` |
| **Sum of Two Numbers** | `"1,2"` | `3` |
| **Multiple Numbers** | `"1,2,3,4"` | `10` |
| **Newline Delimiters** | `"1\n2,3"` | `6` |
| **Custom Delimiters** | `"//;\n1;2"` | `3` |
| **Negative Numbers** | `"1,-2,3"` | **Throws Exception** |
| **Upper Bound Limit** | `"2,1001"` | `2` (Numbers > 1000 ignored) |
| **Multi-char Delimiters**| `"//[***]\n1***2***3"` | `6` |
| **Multiple Delimiters** | `"//[*][%]\n1*2%3"` | `6` |

---

## 🛠️ Installation & Usage

### 1. Prerequisites
Ensure you have the [Dart SDK](https://dart.dev/get-dart) installed on your machine.

### 2. Run Tests
To verify the implementation against the test suite, run:
```bash
dart test
or
fvm dart test
```


## 🧪 Usage Example

```dart
import 'package:string_calculator_tdd/string_calculator.dart';

void main() {
  final calculator = StringCalculator();

  print(calc.add(""));              // 0
  print(calc.add("1,2,3"));         // 6
  print(calc.add("//;\n1;2"));      // 3
  print(calc.add("2,1005"));        // 2 (1005 is ignored)
}
```

---
screenshots/
├── tests_passing.png
├── commit_history.png
└── test_coverage.png (optional)

---

🖥 ![tests passing](screenshots/tests_passing.png)
🧪 ![commit history](screenshots/commit_history.png)
🧪 ![test coverage](screenshots/test_coverage.png)