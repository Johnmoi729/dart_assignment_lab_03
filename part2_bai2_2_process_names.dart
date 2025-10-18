// Bài tập 2.2: Xử lý danh sách tên với hàm nặc danh
// DartPad version

List<String> processNames(List<String> names, String Function(String) processor) {
  return names.map(processor).toList();
}

void main() {
  List<String> names = ['An', 'Bình', 'Cường'];

  print('=== Xử lý danh sách tên ===\n');
  print('Danh sách gốc: ${names.join(', ')}');
  print('');

  // In hoa tất cả chữ cái
  var uppercaseNames = processNames(names, (name) => name.toUpperCase());

  // Thêm tiền tố
  var prefixedNames = processNames(names, (name) => 'Mr./Ms. $name');

  print('Danh sách in hoa: ${uppercaseNames.join(', ')}');
  print('Danh sách với tiền tố: ${prefixedNames.join(', ')}');

  print('\n=== Các cách xử lý khác ===\n');

  // Thêm số thứ tự
  var numberedNames = processNames(names, (name) => '${names.indexOf(name) + 1}. $name');
  print('Danh sách có số thứ tự: ${numberedNames.join(', ')}');

  // Đảo ngược tên
  var reversedNames = processNames(names, (name) => name.split('').reversed.join(''));
  print('Danh sách tên đảo ngược: ${reversedNames.join(', ')}');

  // Thêm độ dài vào tên
  var namesWithLength = processNames(names, (name) => '$name (${name.length} chữ cái)');
  print('Danh sách với độ dài: ${namesWithLength.join(', ')}');

  print('\n=== Test với danh sách khác ===\n');

  List<String> vietnameseNames = ['Nguyễn Văn A', 'Trần Thị B', 'Lê Văn C'];
  print('Danh sách gốc: ${vietnameseNames.join(', ')}');

  var upperVietnamese = processNames(vietnameseNames, (name) => name.toUpperCase());
  var prefixedVietnamese = processNames(vietnameseNames, (name) => 'Anh/Chị $name');

  print('In hoa: ${upperVietnamese.join(', ')}');
  print('Với tiền tố: ${prefixedVietnamese.join(', ')}');
}
