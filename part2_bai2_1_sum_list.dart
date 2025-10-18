// Bài tập 2.1: Tính tổng danh sách với tham số tùy chọn
// DartPad version

int sumList(List<int> numbers, [bool onlyPositive = false]) {
  int sum = 0;
  for (int num in numbers) {
    if (onlyPositive && num <= 0) continue;
    sum += num;
  }
  return sum;
}

void main() {
  List<int> numbers = [-2, 3, -1, 5, 4];

  print('=== Tính tổng danh sách ===\n');
  print('Danh sách số: ${numbers.join(', ')}');
  print('');

  int total = sumList(numbers);
  int positiveTotal = sumList(numbers, true);

  print('Tổng danh sách: $total');
  print('Tổng số dương: $positiveTotal');

  print('\n=== Test với danh sách khác ===\n');

  // Test với danh sách khác
  List<int> numbers2 = [10, -5, 20, -3, 15, -8, 7];
  print('Danh sách số: ${numbers2.join(', ')}');
  print('Tổng danh sách: ${sumList(numbers2)}');
  print('Tổng số dương: ${sumList(numbers2, true)}');

  print('\n=== Test với danh sách toàn số dương ===\n');

  List<int> numbers3 = [1, 2, 3, 4, 5];
  print('Danh sách số: ${numbers3.join(', ')}');
  print('Tổng danh sách: ${sumList(numbers3)}');
  print('Tổng số dương: ${sumList(numbers3, true)}');

  print('\n=== Test với danh sách toàn số âm ===\n');

  List<int> numbers4 = [-1, -2, -3, -4, -5];
  print('Danh sách số: ${numbers4.join(', ')}');
  print('Tổng danh sách: ${sumList(numbers4)}');
  print('Tổng số dương: ${sumList(numbers4, true)}');
}
