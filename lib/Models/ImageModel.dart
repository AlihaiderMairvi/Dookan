// To parse this JSON data, do
//
//     final imageModel = imageModelFromJson(jsonString);

import 'dart:convert';

ImageModel imageModelFromJson(String str) => ImageModel.fromJson(json.decode(str));

String imageModelToJson(ImageModel data) => json.encode(data.toJson());

class ImageModel {
  final bool? success;
  final Data? data;

  ImageModel({
    this.success,
    this.data,
  });

  factory ImageModel.fromJson(Map<String, dynamic> json) => ImageModel(
    success: json["success"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": data?.toJson(),
  };
}

class Data {
  final String? id;
  final String? imageUrl;
  final DateTime? timestamp;
  final int? v;

  Data({
    this.id,
    this.imageUrl,
    this.timestamp,
    this.v,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["_id"],
    imageUrl: json["imageUrl"],
    timestamp: json["timestamp"] == null ? null : DateTime.parse(json["timestamp"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "imageUrl": imageUrl,
    "timestamp": timestamp?.toIso8601String(),
    "__v": v,
  };
}
