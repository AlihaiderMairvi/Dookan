import 'dart:convert';
import 'package:dokanapp/Models/banner.dart';
import 'package:dokanapp/Models/banner_listing.dart';
import 'package:http/http.dart' as http;


class BannerServices{
  String karyanaURL = 'https://karyana-apis-backend.vercel.app';

  //Get all banner
  Future<BannerListingModel> getAllBanner(String token) async {
    try {
      http.Response response = await http.get(
        Uri.parse('$karyanaURL/api/banners'),
        headers: {'Authorization': token},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return BannerListingModel.fromJson(jsonDecode(response.body));
      } else {
        throw response.reasonPhrase.toString();
      }
    } catch (e) {
      rethrow;
    }
  }
}