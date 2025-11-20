import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/review.dart';

class ReviewService {
  static const String PHP_SERVER = 'http://192.168.50.7';

  /// Get all reviews for a book
  Future<List<Review>> getReviews(int bookId) async {
    try {
      final url = '$PHP_SERVER/auth/reviews.php?book_id=$bookId';
      print('📚 Fetching reviews for book $bookId from: $url');

      final response = await http.get(Uri.parse(url));

      print('📡 Response status: ${response.statusCode}');
      print('📡 Response body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);

        if (data['success'] == true && data['reviews'] != null) {
          final List<dynamic> reviewsJson = data['reviews'];
          return reviewsJson.map((json) => Review.fromJson(json)).toList();
        }
      }

      return [];
    } catch (e) {
      print('❌ Error fetching reviews: $e');
      throw Exception('Failed to fetch reviews: $e');
    }
  }

  /// Add a new review
  Future<Review?> addReview({
    required int bookId,
    required int userId,
    required int rating,
    required String comment,
  }) async {
    try {
      final url = '$PHP_SERVER/auth/reviews.php';
      print('📝 Adding review to: $url');

      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'book_id': bookId,
          'user_id': userId,
          'rating': rating,
          'comment': comment,
        }),
      );

      print('📡 Response status: ${response.statusCode}');
      print('📡 Response body: ${response.body}');

      if (response.statusCode == 201) {
        final Map<String, dynamic> data = json.decode(response.body);

        if (data['success'] == true && data['review'] != null) {
          return Review.fromJson(data['review']);
        }
      } else if (response.statusCode == 409) {
        throw Exception('You have already reviewed this book');
      }

      return null;
    } catch (e) {
      print('❌ Error adding review: $e');
      rethrow;
    }
  }

  /// Delete a review
  Future<bool> deleteReview(int reviewId, int userId) async {
    try {
      final url = '$PHP_SERVER/auth/reviews.php';
      print('🗑️ Deleting review $reviewId');

      final response = await http.delete(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'review_id': reviewId,
          'user_id': userId,
        }),
      );

      print('📡 Response status: ${response.statusCode}');

      return response.statusCode == 200;
    } catch (e) {
      print('❌ Error deleting review: $e');
      return false;
    }
  }
}
