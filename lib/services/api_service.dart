import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';
import '../models/category.dart';
import '../models/transaction.dart';
import '../models/cart_item.dart';

class ApiService {
  static const String baseUrl =
      'http://localhost:8000'; // PHP backend without /api prefix

  Future<List<Product>> fetchProducts({String? search, int? categoryId}) async {
    final queryParams = <String, String>{};
    if (search != null) queryParams['search'] = search;
    if (categoryId != null) queryParams['category_id'] = categoryId.toString();

    final uri = Uri.parse(
      '$baseUrl/products',
    ).replace(queryParameters: queryParams);
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load products');
    }
  }

  Future<Product> fetchProduct(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/products/$id'));

    if (response.statusCode == 200) {
      return Product.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load product');
    }
  }

  Future<List<Category>> fetchCategories() async {
    final response = await http.get(Uri.parse('$baseUrl/categories'));

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((json) => Category.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

  Future<Transaction> createTransaction(
    double paidAmount,
    List<CartItem> items,
  ) async {
    final total = items.fold(0.0, (sum, item) => sum + item.totalPrice);
    final change = paidAmount - total;

    final body = {
      'total_amount': total,
      'paid_amount': paidAmount,
      'change_amount': change,
      'items': items.map((item) => item.toJson()).toList(),
    };

    final response = await http.post(
      Uri.parse('$baseUrl/transactions'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(body),
    );

    if (response.statusCode == 201) {
      return Transaction.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to create transaction');
    }
  }

  Future<List<Transaction>> fetchTransactions() async {
    final response = await http.get(Uri.parse('$baseUrl/transactions'));

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((json) => Transaction.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load transactions');
    }
  }

  Future<List<int>> fetchRecommendations(List<int> productIds) async {
    final response = await http.post(
      Uri.parse('$baseUrl/recommendations'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'product_ids': productIds}),
    );

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.cast<int>();
    } else {
      throw Exception('Failed to load recommendations');
    }
  }
}
