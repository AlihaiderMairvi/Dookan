import 'dart:convert';
import 'package:dokanapp/Models/OrderListingModel.dart';
import 'package:dokanapp/Models/OrderModel.dart';
import 'package:http/http.dart' as http;
class OrderServices{
  String karyanaURL = 'https://karyana-apis-backend.vercel.app';

  //Get All Orders
  Future<OrderListingModel> getAllOrders(String token) async {
    try {
      final response = await http.get(
        Uri.parse('$karyanaURL/api/orders/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final decoded = jsonDecode(response.body);
        return OrderListingModel.fromJson(decoded);
      } else {
        throw Exception(
          "Failed: ${response.statusCode}, body: ${response.body}",
        );
      }
    } catch (e) {
      throw Exception("Error fetching orders: $e");
    }
  }

  // ///Create Orders
  // Future<OrderModel> createOrder(
  //     {required String token, required String description}) async {
  //   try {
  //     http.Response response = await http.post(
  //         Uri.parse('$karyanaURL/todos/add'),
  //         headers: {'Content-Type': 'application/json', 'Authorization': token},
  //         body: jsonEncode({"description": description}));
  //
  //     if (response.statusCode == 200 || response.statusCode == 201) {
  //       return OrderModel.fromJson(jsonDecode(response.body));
  //     } else {
  //       throw response.reasonPhrase.toString();
  //     }
  //   } catch (e) {
  //     rethrow;
  //   }
  // }


}