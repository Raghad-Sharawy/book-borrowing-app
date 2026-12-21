
class Book {
  final int id;
  final String title;
  final String author;
  final String category;
  final double price;
  final int quantity;
  final String description;

  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.price,
    required this.quantity,
    required this.description,
  });
  Book copyWithQuantity(int newQuantity) {
    return Book(
      id: id,
      title: title,
      author: author,
      category: category,
      price: price,
      quantity: newQuantity,
      description: description,
    );
  }
}

