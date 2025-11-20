import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/book.dart';

class ApiService {
  // ============================================================
  // ⚠️ CHANGE THIS IP ADDRESS TO YOUR DATABASE SERVER IP ⚠️
  // ============================================================
  // Example: 'http://192.168.1.100:3000'
  // Example: 'http://10.0.0.5:8080'
  // Example: 'http://localhost:3000' (for local testing)
  static const String API_ENDPOINT = 'http://localhost:3000';
  static const String PHP_SERVER = 'http://192.168.50.7';
  // ============================================================

  /// Get all books from the database
  /// Endpoint: GET /api/books/all
  Future<List<Book>> getAllBooks() async {
    try {
      final url = '$API_ENDPOINT/api/books/all';
      print('📚 Fetching books from: $url');

      final response = await http.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        print('✅ Successfully fetched ${jsonData.length} books');
        return jsonData.map((json) => Book.fromJson(json)).toList();
      } else {
        print('❌ Failed to load books: ${response.statusCode}');
        throw Exception('Failed to load books: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Error fetching books: $e');
      throw Exception('Error fetching books: $e');
    }
  }

  /// Add a new book to the database
  /// Endpoint: POST /api/books/add
  /// Returns: true if successful
  Future<bool> addBook(Book book) async {
    try {
      final url = '$API_ENDPOINT/api/books/add';
      print('➕ Adding book to: $url');

      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(book.toJson()),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final result = json.decode(response.body);
        print('✅ Book added successfully: $result');
        return result == true || result == 'true';
      } else {
        print('❌ Failed to add book: ${response.statusCode}');
        return false;
      }
    } catch (e) {
      print('❌ Error adding book: $e');
      throw Exception('Error adding book: $e');
    }
  }

  /// Update an existing book in the database
  /// Endpoint: PUT /api/books/update/{bookId}
  /// Returns: true if successful
  Future<bool> updateBook(Book book) async {
    try {
      final url = '$API_ENDPOINT/api/books/update/${book.id}';
      print('✏️ Updating book at: $url');

      final response = await http.put(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(book.toJson()),
      );

      if (response.statusCode == 200) {
        final result = json.decode(response.body);
        print('✅ Book updated successfully: $result');
        return result == true || result == 'true';
      } else {
        print('❌ Failed to update book: ${response.statusCode}');
        return false;
      }
    } catch (e) {
      print('❌ Error updating book: $e');
      throw Exception('Error updating book: $e');
    }
  }

  /// Delete a book from the database
  /// Endpoint: DELETE /api/books/delete/{bookId}
  /// Returns: true if successful
  Future<bool> deleteBook(int id) async {
    try {
      final url = '$API_ENDPOINT/api/books/delete/$id';
      print('🗑️ Deleting book at: $url');

      final response = await http.delete(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        final result =
            response.body.isNotEmpty ? json.decode(response.body) : true;
        print('✅ Book deleted successfully: $result');
        return result == true || result == 'true';
      } else {
        print('❌ Failed to delete book: ${response.statusCode}');
        return false;
      }
    } catch (e) {
      print('❌ Error deleting book: $e');
      throw Exception('Error deleting book: $e');
    }
  }

  /// Search and filter books
  Future<List<Book>> searchBooks({
    String? search,
    String? category,
    String? sortBy,
  }) async {
    try {
      final queryParams = <String, String>{};
      if (search != null && search.isNotEmpty) {
        queryParams['search'] = search;
      }
      if (category != null && category.isNotEmpty && category != 'All') {
        queryParams['category'] = category;
      }
      if (sortBy != null && sortBy.isNotEmpty) {
        queryParams['sortBy'] = sortBy;
      }

      final uri = Uri.parse('$PHP_SERVER/auth/search_books.php')
          .replace(queryParameters: queryParams);

      print('🔍 Searching books: $uri');

      final response = await http.get(uri);

      print('📡 Response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);

        if (data['success'] == true && data['books'] != null) {
          final List<dynamic> booksJson = data['books'];
          print('✅ Found ${booksJson.length} books');
          return booksJson.map((json) => Book.fromJson(json)).toList();
        }
      }

      return [];
    } catch (e) {
      print('❌ Error searching books: $e');
      throw Exception('Error searching books: $e');
    }
  }
}
