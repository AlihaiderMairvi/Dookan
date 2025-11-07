import 'dart:convert';
import 'package:dokanapp/Models/CategoryListingModel.dart';
import 'package:dokanapp/Models/PrivacyPolicyListingModel.dart';
import 'package:http/http.dart' as http;
class PrivacypolicyServices{
  String karyanaURL = 'https://karyana-apis-backend.vercel.app';

  //Get All Categories
  Future<PrivacyPolicyListingModel> getAllPrivacyPolicies(String token) async {
    try {
      http.Response response = await http.get(
        Uri.parse('$karyanaURL/api/privacy-policies'),
        headers: {'Authorization': token},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return PrivacyPolicyListingModel.fromJson(jsonDecode(response.body));
      } else {
        throw response.reasonPhrase.toString();
      }
    } catch (e) {
      rethrow;
    }
  }
}