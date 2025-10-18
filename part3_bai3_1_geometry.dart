// Bài tập 3.1: Tính toán hình học với các hàm
// DartPad version

import 'dart:math';

// Hàm tính chu vi và diện tích hình chữ nhật
double rectanglePerimeter(double length, double width) {
  if (length <= 0 || width <= 0) return -1;
  return 2 * (length + width);
}

double rectangleArea(double length, double width) {
  if (length <= 0 || width <= 0) return -1;
  return length * width;
}

// Hàm tính chu vi và diện tích hình tròn
double circlePerimeter(double radius) {
  if (radius <= 0) return -1;
  return 2 * pi * radius;
}

double circleArea(double radius) {
  if (radius <= 0) return -1;
  return pi * radius * radius;
}

// Hàm tính chu vi và diện tích hình tam giác (công thức Heron)
double trianglePerimeter(double a, double b, double c) {
  if (a <= 0 || b <= 0 || c <= 0 || a + b <= c || b + c <= a || a + c <= b) return -1;
  return a + b + c;
}

double triangleArea(double a, double b, double c) {
  if (a <= 0 || b <= 0 || c <= 0 || a + b <= c || b + c <= a || a + c <= b) return -1;
  double s = (a + b + c) / 2;
  return sqrt(s * (s - a) * (s - b) * (s - c));
}

void main() {
  print('=== CHƯƠNG TRÌNH TÍNH TOÁN HÌNH HỌC ===\n');

  // Test hình chữ nhật
  double rectLength = 5.0, rectWidth = 3.0;
  print('--- HÌNH CHỮ NHẬT ---');
  print('Chiều dài: $rectLength, Chiều rộng: $rectWidth');
  print('Hình chữ nhật: Chu vi ${rectanglePerimeter(rectLength, rectWidth).toStringAsFixed(2)}, Diện tích ${rectangleArea(rectLength, rectWidth).toStringAsFixed(2)}');

  print('');

  // Test hình tròn
  double radius = 4.0;
  print('--- HÌNH TRÒN ---');
  print('Bán kính: $radius');
  print('Hình tròn: Chu vi ${circlePerimeter(radius).toStringAsFixed(2)}, Diện tích ${circleArea(radius).toStringAsFixed(2)}');

  print('');

  // Test hình tam giác
  double triA = 3.0, triB = 4.0, triC = 5.0;
  print('--- HÌNH TAM GIÁC ---');
  print('Các cạnh: a = $triA, b = $triB, c = $triC');
  print('Hình tam giác: Chu vi ${trianglePerimeter(triA, triB, triC).toStringAsFixed(2)}, Diện tích ${triangleArea(triA, triB, triC).toStringAsFixed(2)}');

  print('\n=== TEST VỚI CÁC GIÁ TRỊ KHÁC ===\n');

  // Test với hình chữ nhật khác
  print('--- HÌNH CHỮ NHẬT (10 x 7) ---');
  double rectLength2 = 10.0, rectWidth2 = 7.0;
  print('Chu vi: ${rectanglePerimeter(rectLength2, rectWidth2).toStringAsFixed(2)}');
  print('Diện tích: ${rectangleArea(rectLength2, rectWidth2).toStringAsFixed(2)}');

  print('');

  // Test với hình tròn khác
  print('--- HÌNH TRÒN (r = 7.5) ---');
  double radius2 = 7.5;
  print('Chu vi: ${circlePerimeter(radius2).toStringAsFixed(2)}');
  print('Diện tích: ${circleArea(radius2).toStringAsFixed(2)}');

  print('');

  // Test với tam giác đều
  print('--- TAM GIÁC ĐỀU (cạnh = 6) ---');
  double triSide = 6.0;
  print('Chu vi: ${trianglePerimeter(triSide, triSide, triSide).toStringAsFixed(2)}');
  print('Diện tích: ${triangleArea(triSide, triSide, triSide).toStringAsFixed(2)}');

  print('\n=== TEST DỮ LIỆU KHÔNG HỢP LỆ ===\n');

  // Test với dữ liệu không hợp lệ
  print('Hình chữ nhật (-5 x 3): ${rectangleArea(-5, 3)}');
  print('Hình tròn (r = -2): ${circleArea(-2)}');
  print('Tam giác (1, 2, 10): ${triangleArea(1, 2, 10)} (không thỏa bất đẳng thức tam giác)');
}
