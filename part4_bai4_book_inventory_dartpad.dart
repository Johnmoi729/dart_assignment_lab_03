// Bài tập 4.1: Quản lý kho sách (DartPad version - với dữ liệu mẫu)
// Phiên bản này sử dụng dữ liệu mẫu thay vì nhập từ bàn phím

List<Map<String, dynamic>> getSampleBooks() {
  return [
    {'name': 'Sách Văn học A', 'price': 25.0, 'quantity': 3, 'genre': 'Văn học'},
    {'name': 'Sách Khoa học B', 'price': 40.0, 'quantity': 10, 'genre': 'Khoa học'},
    {'name': 'Sách Kỹ thuật C', 'price': 30.0, 'quantity': 2, 'genre': 'Kỹ thuật'},
    {'name': 'Sách Văn học D', 'price': 35.0, 'quantity': 4, 'genre': 'Văn học'},
    {'name': 'Sách Khoa học E', 'price': 45.0, 'quantity': 7, 'genre': 'Khoa học'},
    {'name': 'Sách Kỹ thuật F', 'price': 50.0, 'quantity': 1, 'genre': 'Kỹ thuật'},
    {'name': 'Sách Văn học G', 'price': 20.0, 'quantity': 8, 'genre': 'Văn học'},
    {'name': 'Sách Khoa học H', 'price': 55.0, 'quantity': 3, 'genre': 'Khoa học'},
  ];
}

double calculateTotalValue(List<Map<String, dynamic>> books) {
  double total = 0;
  for (var book in books) {
    total += book['price'] * book['quantity'];
  }
  return total;
}

Map<String, dynamic>? findMostExpensiveBook(List<Map<String, dynamic>> books, [String? genre]) {
  List<Map<String, dynamic>> filteredBooks = genre == null ? books : books.where((b) => b['genre'] == genre).toList();
  if (filteredBooks.isEmpty) return null;
  return filteredBooks.reduce((a, b) => a['price'] > b['price'] ? a : b);
}

List<Map<String, dynamic>> filterLowStockBooks(List<Map<String, dynamic>> books) {
  var lowStock = books.where((b) => b['quantity'] < 5).toList();
  lowStock.sort((a, b) => b['price'].compareTo(a['price']));
  return lowStock;
}

void printBookList(List<Map<String, dynamic>> books) {
  for (var book in books) {
    print('${book['name']}, Giá: ${book['price']}, Số lượng: ${book['quantity']}, Thể loại: ${book['genre']}');
  }
}

void main() {
  print('=== HỆ THỐNG QUẢN LÝ KHO SÁCH ===\n');

  List<Map<String, dynamic>> books = getSampleBooks();

  // In danh sách sách
  print('--- DANH SÁCH SÁCH ---');
  printBookList(books);

  print('\n--- TỔNG GIÁ TRỊ KHO ---');
  double totalValue = calculateTotalValue(books);
  print('Tổng giá trị kho: ${totalValue.toStringAsFixed(2)}');

  print('\n--- SÁCH GIÁ CAO NHẤT THEO THỂ LOẠI ---');

  // Tìm sách giá cao nhất theo từng thể loại
  List<String> genres = ['Văn học', 'Khoa học', 'Kỹ thuật'];

  for (String genre in genres) {
    var mostExpensive = findMostExpensiveBook(books, genre);
    if (mostExpensive != null) {
      print('Sách giá cao nhất (thể loại $genre): ${mostExpensive['name']}, Giá: ${mostExpensive['price']}');
    } else {
      print('Không có sách thể loại $genre');
    }
  }

  // Tìm sách giá cao nhất tổng thể
  print('\n--- SÁCH GIÁ CAO NHẤT TỔNG THỂ ---');
  var mostExpensiveOverall = findMostExpensiveBook(books);
  if (mostExpensiveOverall != null) {
    print('Sách giá cao nhất: ${mostExpensiveOverall['name']}, Giá: ${mostExpensiveOverall['price']}, Thể loại: ${mostExpensiveOverall['genre']}');
  }

  print('\n--- SÁCH TỒN KHO THẤP (<5) ---');
  var lowStockBooks = filterLowStockBooks(books);
  if (lowStockBooks.isEmpty) {
    print('Không có sách tồn kho thấp');
  } else {
    print('Danh sách sách tồn kho thấp (sắp xếp theo giá giảm dần):');
    for (var book in lowStockBooks) {
      print('${book['name']}, Giá: ${book['price']}, Số lượng: ${book['quantity']}');
    }
  }

  print('\n--- THỐNG KÊ THEO THỂ LOẠI ---');
  for (String genre in genres) {
    var booksInGenre = books.where((b) => b['genre'] == genre).toList();
    int totalQuantity = booksInGenre.fold(0, (sum, book) => sum + (book['quantity'] as int));
    double totalPrice = booksInGenre.fold(0, (sum, book) => sum + (book['price'] * book['quantity']));

    print('$genre: ${booksInGenre.length} đầu sách, Tổng số lượng: $totalQuantity, Tổng giá trị: ${totalPrice.toStringAsFixed(2)}');
  }

  print('\n=== KẾT THÚC CHƯƠNG TRÌNH ===');
}
