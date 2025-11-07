// To parse this JSON data, do
//
//     final cartModel = cartModelFromJson(jsonString);

import 'dart:convert';

CartModel cartModelFromJson(String str) => CartModel.fromJson(json.decode(str));

String cartModelToJson(CartModel data) => json.encode(data.toJson());

class CartModel {
  final bool? success;
  final Cart? cart;

  CartModel({
    this.success,
    this.cart,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) => CartModel(
    success: json["success"],
    cart: json["cart"] == null ? null : Cart.fromJson(json["cart"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "cart": cart?.toJson(),
  };
}

class Cart {
  final String? id;
  final String? user;
  final List<Item>? items;
  final int? totalAmount;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;

  Cart({
    this.id,
    this.user,
    this.items,
    this.totalAmount,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Cart.fromJson(Map<String, dynamic> json) => Cart(
    id: json["_id"],
    user: json["user"],
    items: json["items"] == null ? [] : List<Item>.from(json["items"]!.map((x) => Item.fromJson(x))),
    totalAmount: json["totalAmount"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "user": user,
    "items": items == null ? [] : List<dynamic>.from(items!.map((x) => x.toJson())),
    "totalAmount": totalAmount,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
  };
}

class Item {
  final Product? product;
  final int? quantity;
  final int? price;
  final String? id;

  Item({
    this.product,
    this.quantity,
    this.price,
    this.id,
  });

  factory Item.fromJson(Map<String, dynamic> json) => Item(
    product: json["product"] == null ? null : Product.fromJson(json["product"]),
    quantity: json["quantity"],
    price: json["price"],
    id: json["_id"],
  );

  Map<String, dynamic> toJson() => {
    "product": product?.toJson(),
    "quantity": quantity,
    "price": price,
    "_id": id,
  };
}

class Product {
  final String? id;
  final String? name;
  final int? price;
  final String? image;

  Product({
    this.id,
    this.name,
    this.price,
    this.image,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json["_id"],
    name: json["name"],
    price: json["price"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
    "price": price,
    "image": image,
  };
}
