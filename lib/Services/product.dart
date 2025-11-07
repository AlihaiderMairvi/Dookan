import 'dart:convert';
import 'package:dokanapp/Models/ProductListingModel.dart';
import 'package:http/http.dart' as http;
class ProductServices{

  String karyanaURL = 'https://karyana-apis-backend.vercel.app';
  //Get All Categories
  Future<ProductListingModel> getAllProducts(String token) async {
    try {
      http.Response response = await http.get(
        Uri.parse('$karyanaURL/api/products/all'),
        headers: {'Authorization': token},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ProductListingModel.fromJson(jsonDecode(response.body));
      } else {
        throw response.reasonPhrase.toString();
      }
    } catch (e) {
      rethrow;
    }
  }
}