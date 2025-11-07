import 'dart:convert';
import 'package:dokanapp/Models/CartModel.dart';
import 'package:dokanapp/Models/ProductListingModel.dart';
import 'package:http/http.dart' as http;
class CartServices{

  String karyanaURL = 'https://karyana-apis-backend.vercel.app';
  //Get All Categories
  Future<CartModel> getAllProducts(String token) async {
    try {
      http.Response response = await http.get(
        Uri.parse('$karyanaURL/api/cart/get'),
        headers: {'Authorization': token},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return CartModel.fromJson(jsonDecode(response.body));
      } else {
        throw response.reasonPhrase.toString();
      }
    } catch (e) {
      rethrow;
    }
  }
}