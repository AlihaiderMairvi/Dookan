// To parse this JSON data, do
//
//     final categoryListingModel = categoryListingModelFromJson(jsonString);

import 'dart:convert';

CategoryListingModel categoryListingModelFromJson(String str) => CategoryListingModel.fromJson(json.decode(str));

String categoryListingModelToJson(CategoryListingModel data) => json.encode(data.toJson());

class CategoryListingModel {
  final bool? success;
  final int? count;
  final List<Category>? categories;

  CategoryListingModel({
    this.success,
    this.count,
    this.categories,
  });

  factory CategoryListingModel.fromJson(Map<String, dynamic> json) => CategoryListingModel(
    success: json["success"],
    count: json["count"],
    categories: json["categories"] == null ? [] : List<Category>.from(json["categories"]!.map((x) => Category.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "count": count,
    "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
  };
}

class Category {
  final String? id;
  final String? name;
  final String? image;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;

  Category({
    this.id,
    this.name,
    this.image,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json["_id"],
    name: json["name"],
    image: json["image"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
    "image": image,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
  };
}
