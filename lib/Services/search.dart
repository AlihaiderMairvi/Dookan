import 'dart:convert';
import 'package:dokanapp/Models/ProductListingModel.dart';
import 'package:dokanapp/Models/SearchModelListing.dart';
import 'package:http/http.dart' as http;
class SearchServices{

  String karyanaURL = 'https://karyana-apis-backend.vercel.app';
  //Get All Categories
  Future<SearchModelListing> searchProduct(String token, String searchKey) async {
    try {
      http.Response response = await http.get(
        Uri.parse('$karyanaURL/api/products/search?name=$searchKey'),
        headers: {'Authorization': token},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return SearchModelListing.fromJson(jsonDecode(response.body));
      } else {
        throw response.reasonPhrase.toString();
      }
    } catch (e) {
      rethrow;
    }
  }
}