// Bài tập 1.2: Kiểm tra số Armstrong
// DartPad version

import 'dart:math';

bool isArmstrong(int n) {
  if (n <= 0) return false;

  int temp = n;
  int digits = n.toString().length;
  int sum = 0;

  while (temp > 0) {
    int digit = temp % 10;
    sum += pow(digit, digits).toInt();
    temp ~/= 10;
  }

  return sum == n;
}

void main() {
  // Test với các số Armstrong
  List<int> testNumbers = [153, 370, 371, 407, 9474, 1634, 8208];

  print('=== Kiểm tra số Armstrong ===\n');

  for (int number in testNumbers) {
    print('$number ${isArmstrong(number) ? "là" : "không phải"} số Armstrong');
  }

  print('\n=== Kiểm tra số không phải Armstrong ===\n');

  // Test với các số không phải Armstrong
  List<int> nonArmstrongNumbers = [100, 200, 500, 1000];

  for (int number in nonArmstrongNumbers) {
    print('$number ${isArmstrong(number) ? "là" : "không phải"} số Armstrong');
  }

  print('\n=== Giải thích ===');
  print('153 = 1³ + 5³ + 3³ = 1 + 125 + 27 = 153');
  print('370 = 3³ + 7³ + 0³ = 27 + 343 + 0 = 370');
  print('9474 = 9⁴ + 4⁴ + 7⁴ + 4⁴ = 6561 + 256 + 2401 + 256 = 9474');
}
