import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const base = 'https://fakestoreapi.com';

  static Future<List<Product>> getProducts() async {
    final res = await http.get(Uri.parse('$base/products'));
    if (res.statusCode != 200) throw Exception('Failed to load products');
    final list = json.decode(res.body) as List;
    return list.map((e) => Product.fromJson(e)).toList();
  }
}
