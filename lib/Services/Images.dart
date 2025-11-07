import 'dart:convert';
import 'package:dokanapp/Models/CategoryListingModel.dart';
import 'package:dokanapp/Models/ImageListingModel.dart';
import 'package:http/http.dart' as http;
class ImagesServices{
  String karyanaURL = 'https://karyana-apis-backend.vercel.app';

  //Get All Categories
  Future<ImageListingModel> getAllImages(String token) async {
    try {
      http.Response response = await http.get(
        Uri.parse('$karyanaURL/api/images/get-images'),
        headers: {'Authorization': token},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ImageListingModel.fromJson(jsonDecode(response.body));
      } else {
        throw response.reasonPhrase.toString();
      }
    } catch (e) {
      rethrow;
    }
  }
}