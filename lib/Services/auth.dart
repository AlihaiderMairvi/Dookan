import 'dart:convert';
import 'dart:developer';

import 'package:dokanapp/Models/login.dart';
import 'package:dokanapp/Models/register.dart';
import 'package:http/http.dart' as http;

class AuthServices {
  String karyanaURL = 'https://karyana-apis-backend.vercel.app';

  ///Register
  Future<RegisterModel> registerUser(
      {required String fullName,
      required String phoneNumber,
      required String shopName,
      required String email,
      required String shopAddress,
      required String password}) async {
    try {
      http.Response response =
          await http.post(Uri.parse('$karyanaURL/api/users/register'),
              headers: {'Content-Type': 'application/json'},
              body: jsonEncode({
                "name": fullName,
                "phoneNumber": phoneNumber,
                "shopName": shopName,
                "email": email,
                "shopAddress": shopAddress,
                "password": password
              }));
log(response.body.toString());
      if (response.statusCode == 200 || response.statusCode == 201) {
        return RegisterModel.fromJson(jsonDecode(response.body));
      } else {
        throw response.reasonPhrase.toString();
      }
    } catch (e) {
      rethrow;
    }
  }

  ///Login
  Future<LoginModel> loginUser(
      {required String email, required String password}) async {
    try {
      http.Response response = await http.post(
          Uri.parse('$karyanaURL/api/users/login'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({"email": email, "password": password}));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return LoginModel.fromJson(jsonDecode(response.body));
      } else {
        throw response.reasonPhrase.toString();
      }
    } catch (e) {
      rethrow;
    }
  }

  ///Get Profile
// Future<UserModel> getProfile(String token) async {
//   try {
//     http.Response response = await http.get(
//         Uri.parse('$todoURL/users/profile'),
//         headers: {'Authorization': token});
//
//     if (response.statusCode == 200 || response.statusCode == 201) {
//       return UserModel.fromJson(jsonDecode(response.body));
//     } else {
//       throw response.reasonPhrase.toString();
//     }
//   } catch (e) {
//     rethrow;
//   }
// }

  ///Update Profile
// Future<bool> updateProfile(
//     {required String token, required String name}) async {
//   try {
//     http.Response response = await http.put(
//         Uri.parse('$todoURL/users/profile'),
//         headers: {'Authorization': token, 'Content-Type': 'application/json'},
//         body: jsonEncode({"name": name}));
//
//     if (response.statusCode == 200 || response.statusCode == 201) {
//       return true;
//     } else {
//       throw response.reasonPhrase.toString();
//     }
//   } catch (e) {
//     rethrow;
//   }
// }
}
