// To parse this JSON data, do
//
//     final brandModel = brandModelFromJson(jsonString);

import 'dart:convert';

BrandModel brandModelFromJson(String str) => BrandModel.fromJson(json.decode(str));

String brandModelToJson(BrandModel data) => json.encode(data.toJson());

class BrandModel {
  final bool? success;
  final int? count;
  final Brands? brands;

  BrandModel({
    this.success,
    this.count,
    this.brands,
  });

  factory BrandModel.fromJson(Map<String, dynamic> json) => BrandModel(
    success: json["success"],
    count: json["count"],
    brands: json["brands"] == null ? null : Brands.fromJson(json["brands"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "count": count,
    "brands": brands?.toJson(),
  };
}

class Brands {
  final String? id;
  final String? name;
  final String? image;
  final dynamic category;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;

  Brands({
    this.id,
    this.name,
    this.image,
    this.category,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Brands.fromJson(Map<String, dynamic> json) => Brands(
    id: json["_id"],
    name: json["name"],
    image: json["image"],
    category: json["category"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
    "image": image,
    "category": category,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
  };
}
