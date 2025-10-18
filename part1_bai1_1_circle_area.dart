// Bài tập 1.1: Tính diện tích hình tròn và kiểm tra bán kính hợp lệ
// DartPad version

import 'dart:math';

double calculateCircleArea(double radius) {
  if (radius <= 0) {
    print('Bán kính không hợp lệ');
    return -1;
  }
  return pi * radius * radius;
}

void main() {
  // Test với bán kính hợp lệ
  double radius1 = 5.0;
  double area1 = calculateCircleArea(radius1);
  if (area1 != -1) {
    print('Diện tích hình tròn (r = $radius1): ${area1.toStringAsFixed(2)}');
  }

  print(''); // Dòng trống

  // Test với bán kính không hợp lệ
  double radius2 = -3.0;
  double area2 = calculateCircleArea(radius2);
  if (area2 != -1) {
    print('Diện tích hình tròn (r = $radius2): ${area2.toStringAsFixed(2)}');
  }

  print(''); // Dòng trống

  // Test với bán kính bằng 0
  double radius3 = 0.0;
  double area3 = calculateCircleArea(radius3);
  if (area3 != -1) {
    print('Diện tích hình tròn (r = $radius3): ${area3.toStringAsFixed(2)}');
  }

  print(''); // Dòng trống

  // Test với bán kính khác
  double radius4 = 10.5;
  double area4 = calculateCircleArea(radius4);
  if (area4 != -1) {
    print('Diện tích hình tròn (r = $radius4): ${area4.toStringAsFixed(2)}');
  }
}
