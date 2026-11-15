
// Week 1 Dart exercises — variables, operators, control flow, functions,
//collections. Replace each `throw UnimplementedError()` with a working
// implementation. Run the tests with:
//
//  flutter test test/exercises
//
// The worked examples from the lecture are in lecture_examples.dart.

// Returns 'Fizz' if [n] is divisible by 3, 'Buzz' if divisible by 5,
// 'FizzBuzz' if divisible by both, otherwise [n] as a string.
String fizzBuzz(int n) {
  if (n % 3 == 0 && n % 5 == 0) {
    return 'FizzBuzz';
  } else if (n % 3 == 0) {
    return 'Fizz';
  } else if (n % 5 == 0) {
    return 'Buzz';
  } else {
    return n.toString();
  }
}

/// Returns the average of positive numbers. Returns 0 if none exist.
double averageOfPositives(List<double> numbers) {
  double sum = 0;
  int count = 0;

  for (double number in numbers) {
    if (number > 0) {
      sum += number;
      count++;
    }
  }

  if (count == 0) {
    return 0;
  }

  return sum / count;
}

/// Returns the BMI category. Throws ArgumentError for zero or negative BMI.
String bmiCategory(double bmi) {
  if (bmi <= 0) {
    throw ArgumentError('BMI must be greater than zero');
  }

  if (bmi < 18.5) {
    return 'Underweight';
  } else if (bmi < 25) {
    return 'Normal';
  } else if (bmi < 30) {
    return 'Overweight';
  } else {
    return 'Obese';
  }
}

//Checks whether text is a palindrome, ignoring case and non-alphanumeric
//characters.
bool isPalindrome(String text) {
  final cleaned = text.toLowerCase().replaceAll(RegExp('[^a-z0-9]'), '');
  final reversed = cleaned.split('').reversed.join();

  return cleaned == reversed;
}

// Counts occurrences of each letter a–z, ignoring case.
Map<String, int> letterCount(String text) {
  final Map<String, int> counts = {};

  final String cleaned = text.toLowerCase();

  for (int i = 0; i < cleaned.length; i++) {
    final String letter = cleaned[i];

    if (RegExp('[a-z]').hasMatch(letter)) {
      counts[letter] = (counts[letter] ?? 0) + 1;
    }
  }

  return counts;
}

// Converts kilometres to miles by default, or miles to kilometres
// when [toKilometres] is true. Rounds to one decimal place.
double convertDistance(double value, {bool toKilometres = false}) {
  final double result;

  if (toKilometres) {
    result = value / 0.621371;
  } else {
    result = value * 0.621371;
  }

  return (result * 10).round() / 10;
}

// Returns the first [count] Fibonacci numbers. Non-positive count
// returns an empty list.
List<int> fibonacci(int count) {
  final List<int> numbers = [];

  if (count <= 0) {
    return numbers;
  }

  int first = 0;
  int second = 1;

  for (int i = 0; i < count; i++) {
    numbers.add(first);

    final int next = first + second;
    first = second;
    second = next;
  }

  return numbers;
}

// Summarises a nullable value according to its type.
String summarise(Object? value) {
  if (value == null) {
    return 'no value';
  } else if (value is bool) {
    return value ? 'yes' : 'no';
  } else if (value is double) {
    return 'a decimal number';
  } else if (value is String) {
    return '"$value" has ${value.length} characters';
  } else if (value is Map) {
    return 'a map with ${value.length} entries';
  } else {
    return 'unknown';
  }
}
