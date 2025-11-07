// To parse this JSON data, do
//
//     final bannerListingModel = bannerListingModelFromJson(jsonString);

import 'dart:convert';

import 'package:dokanapp/Models/banner.dart';

class BannerListingModel {
  final bool? success;
  final int? count;
  final List<Banners>? banners;

  BannerListingModel({
    this.success,
    this.count,
    this.banners,
  });

  factory BannerListingModel.fromJson(Map<String, dynamic> json) => BannerListingModel(
    success: json["success"],
    count: json["count"],
    banners: json["banners"] == null ? [] : List<Banners>.from(json["banners"]!.map((x) => Banners.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "count": count,
    "banners": banners == null ? [] : List<dynamic>.from(banners!.map((x) => x.toJson())),
  };
}
