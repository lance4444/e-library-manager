import 'package:flutter/foundation.dart';
import '../models/book.dart';
import '../services/api_service.dart';

class BookProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  List<Book> _books = [];
  bool _isLoading = false;
  String? _error;

  List<Book> get books => _books;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Fetch all books
  Future<void> fetchBooks() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _books = await _apiService.getAllBooks();
      _error = null;
    } catch (e) {
      _error = e.toString();
      _books = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add a new book
  Future<bool> addBook(Book book) async {
    try {
      final success = await _apiService.addBook(book);
      if (success) {
        // Refresh the book list to get the new book with ID from server
        await fetchBooks();
      }
      return success;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Update a book
  Future<bool> updateBook(Book book) async {
    try {
      final success = await _apiService.updateBook(book);
      if (success) {
        final index = _books.indexWhere((b) => b.id == book.id);
        if (index != -1) {
          _books[index] = book;
          notifyListeners();
        }
      }
      return success;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Delete a book
  Future<bool> deleteBook(int id) async {
    try {
      await _apiService.deleteBook(id);
      _books.removeWhere((book) => book.id == id);
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
