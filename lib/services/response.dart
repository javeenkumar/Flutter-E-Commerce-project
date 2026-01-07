
import 'dart:convert';
import 'package:ecommerce/models/ProductModel.dart';
import 'package:ecommerce/utiles/app_url.dart';
import 'package:http/http.dart' as http show get;

class ProductApi {
  Future<List<productModel>> productresponse() async {
    try {
      final response = await http.get(Uri.parse(APPURL.producturl)).timeout(Duration(seconds: 12));
      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        return data.map((item) => productModel.fromJson(item)).toList();
      } else {
        throw Exception("Failed to load products: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching products: $e");
    }
  }
}
