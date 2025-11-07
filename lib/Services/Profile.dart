import 'dart:convert';
import 'package:dokanapp/Models/CategoryListingModel.dart';
import 'package:dokanapp/Models/Profile.dart';
import 'package:http/http.dart' as http;
class ProfileServices{
  String karyanaURL = 'https://karyana-apis-backend.vercel.app';

  //Get All Categories
  Future<ProfileModel> getAllProfile(String token) async {
    try {
      http.Response response = await http.get(
        Uri.parse('$karyanaURL/api/users/profile'),
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ProfileModel.fromJson(jsonDecode(response.body));
      } else {
        throw response.reasonPhrase.toString();
      }
    } catch (e) {
      rethrow;
    }
  }
}