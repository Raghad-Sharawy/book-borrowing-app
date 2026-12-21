
import '../models/book.dart';

// Mock data: later this list will come from the backend
final List<Book> mockBooks = [
  Book(
    id: 1,
    title: 'The Little Prince',
    author: 'Antoine de Saint-Exupery',
    category: 'Novels',
    price: 5.0,
    quantity: 4,
    description: 'A poetic tale about a young prince who travels the stars.',
  ),
  Book(
    id: 2,
    title: 'Pride and Prejudice',
    author: 'Jane Austen',
    category: 'Novels',
    price: 6.5,
    quantity: 0,
    description: 'A classic story about love, family and social class.',
  ),
  Book(
    id: 3,
    title: 'A Brief History of Time',
    author: 'Stephen Hawking',
    category: 'Science',
    price: 8.0,
    quantity: 2,
    description: 'An introduction to the universe, black holes and time.',
  ),
  Book(
    id: 4,
    title: 'Clean Code',
    author: 'Robert C. Martin',
    category: 'Programming',
    price: 10.0,
    quantity: 3,
    description: 'A handbook of good practices for writing readable code.',
  ),
  Book(
    id: 5,
    title: 'The Story of Art',
    author: 'E. H. Gombrich',
    category: 'Art',
    price: 9.0,
    quantity: 1,
    description: 'A friendly journey through the history of art.',
  ),
];

