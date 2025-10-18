// Bài tập 3.2: Tìm dãy số Fibonacci
// DartPad version

List<int> generateFibonacci(int n) {
  if (n <= 0) return [];
  List<int> fib = [0, 1];
  if (n == 1) return [0];
  for (int i = 2; i < n; i++) {
    fib.add(fib[i - 1] + fib[i - 2]);
  }
  return fib;
}

bool isFibonacciNumber(int x) {
  if (x < 0) return false;
  int a = 0, b = 1;
  while (a <= x) {
    if (a == x) return true;
    int temp = a + b;
    a = b;
    b = temp;
  }
  return false;
}

void main() {
  print('=== CHƯƠNG TRÌNH TÌM DÃY SỐ FIBONACCI ===\n');

  // Test sinh dãy Fibonacci
  int n = 10;
  List<int> fibSequence = generateFibonacci(n);
  print('Dãy Fibonacci đến số thứ $n: ${fibSequence.join(', ')}');

  print('');

  // Test kiểm tra số thuộc dãy Fibonacci
  int x = 8;
  print('Số $x ${isFibonacciNumber(x) ? "thuộc" : "không thuộc"} dãy Fibonacci');

  print('\n=== KIỂM TRA CÁC SỐ KHÁC ===\n');

  // Test với nhiều số
  List<int> testNumbers = [0, 1, 2, 3, 5, 7, 8, 13, 20, 21, 34, 55, 89, 100, 144];

  for (int num in testNumbers) {
    print('Số $num ${isFibonacciNumber(num) ? "thuộc" : "không thuộc"} dãy Fibonacci');
  }

  print('\n=== DÃY FIBONACCI VỚI CÁC GIÁ TRỊ N KHÁC ===\n');

  // Sinh dãy với n khác nhau
  List<int> nValues = [5, 15, 20];

  for (int nVal in nValues) {
    List<int> fib = generateFibonacci(nVal);
    print('Dãy Fibonacci đến số thứ $nVal:');
    print(fib.join(', '));
    print('');
  }

  print('=== THÔNG TIN BỔ SUNG ===\n');

  // Hiển thị các số Fibonacci đầu tiên với giải thích
  print('Các số Fibonacci đầu tiên:');
  print('F(0) = 0');
  print('F(1) = 1');
  print('F(2) = F(1) + F(0) = 1 + 0 = 1');
  print('F(3) = F(2) + F(1) = 1 + 1 = 2');
  print('F(4) = F(3) + F(2) = 2 + 1 = 3');
  print('F(5) = F(4) + F(3) = 3 + 2 = 5');
  print('F(6) = F(5) + F(4) = 5 + 3 = 8');
  print('F(7) = F(6) + F(5) = 8 + 5 = 13');
  print('...');

  print('\n=== TEST EDGE CASES ===\n');

  // Test với n = 0, 1, 2
  print('Fibonacci với n = 0: ${generateFibonacci(0)}');
  print('Fibonacci với n = 1: ${generateFibonacci(1)}');
  print('Fibonacci với n = 2: ${generateFibonacci(2)}');

  print('');

  // Test với số âm
  print('Số -5 ${isFibonacciNumber(-5) ? "thuộc" : "không thuộc"} dãy Fibonacci');
  print('Số 0 ${isFibonacciNumber(0) ? "thuộc" : "không thuộc"} dãy Fibonacci');
}
