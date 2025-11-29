class Product {
  final int? id;
  final String name;
  final String imagePath;
  final String category;
  final String code;
  int stockIn;
  int stockOut;
  int stockRemaining;

  Product({
    this.id,
    required this.name,
    required this.imagePath,
    required this.category,
    required this.code,
    required this.stockIn,
    required this.stockOut,
    required this.stockRemaining,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'imagePath': imagePath,
      'category': category,
      'code': code,
      'stockIn': stockIn,
      'stockOut': stockOut,
      'stockRemaining': stockRemaining,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      name: map['name'],
      imagePath: map['imagePath'],
      category: map['category'],
      code: map['code'],
      stockIn: map['stockIn'],
      stockOut: map['stockOut'],
      stockRemaining: map['stockRemaining'],
    );
  }
}
