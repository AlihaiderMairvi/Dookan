import 'dart:convert';
import 'package:dokanapp/Models/CategoryListingModel.dart';
import 'package:http/http.dart' as http;
class CategoryServices{
  String karyanaURL = 'https://karyana-apis-backend.vercel.app';

  //Get All Categories
  Future<CategoryListingModel> getAllCategories(String token) async {
    try {
      http.Response response = await http.get(
        Uri.parse('$karyanaURL/api/categories/all'),
        headers: {'Authorization': token},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return CategoryListingModel.fromJson(jsonDecode(response.body));
      } else {
        throw response.reasonPhrase.toString();
      }
    } catch (e) {
      rethrow;
    }
  }
}