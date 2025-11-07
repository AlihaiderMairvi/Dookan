// To parse this JSON data, do
//
//     final imageListingModel = imageListingModelFromJson(jsonString);

import 'dart:convert';

ImageListingModel imageListingModelFromJson(String str) => ImageListingModel.fromJson(json.decode(str));

String imageListingModelToJson(ImageListingModel data) => json.encode(data.toJson());

class ImageListingModel {
  final bool? success;
  final List<Datum>? data;

  ImageListingModel({
    this.success,
    this.data,
  });

  factory ImageListingModel.fromJson(Map<String, dynamic> json) => ImageListingModel(
    success: json["success"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Datum {
  final String? id;
  final String? imageUrl;
  final DateTime? timestamp;
  final int? v;

  Datum({
    this.id,
    this.imageUrl,
    this.timestamp,
    this.v,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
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
