// To parse this JSON data, do
//
//     final productModel = productModelFromJson(jsonString);

import 'dart:convert';

ProductModel productModelFromJson(String str) => ProductModel.fromJson(json.decode(str));

String productModelToJson(ProductModel data) => json.encode(data.toJson());

class ProductModel {
  final bool? success;
  final int? count;
  final Products? products;

  ProductModel({
    this.success,
    this.count,
    this.products,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    success: json["success"],
    count: json["count"],
    products: json["products"] == null ? null : Products.fromJson(json["products"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "count": count,
    "products": products?.toJson(),
  };
}

class Products {
  final String? id;
  final String? name;
  final String? description;
  final int? price;
  final String? image;
  final dynamic category;
  final dynamic brand;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;

  Products({
    this.id,
    this.name,
    this.description,
    this.price,
    this.image,
    this.category,
    this.brand,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Products.fromJson(Map<String, dynamic> json) => Products(
    id: json["_id"],
    name: json["name"],
    description: json["description"],
    price: json["price"],
    image: json["image"],
    category: json["category"],
    brand: json["brand"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
    "description": description,
    "price": price,
    "image": image,
    "category": category,
    "brand": brand,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
  };
}
