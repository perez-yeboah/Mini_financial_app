import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/investment_model.dart';

class CryptoService {
  static const String _url =
      "https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd&order=market_cap_desc&per_page=10&page=1&sparkline=false";

  static Future<List<Investment>> fetchInvestments() async {
    final response = await http.get(Uri.parse(_url));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => Investment.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load investments");
    }
  }
}
