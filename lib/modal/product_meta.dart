


import 'package:json_annotation/json_annotation.dart';

part 'product_meta.g.dart';

@JsonSerializable()
class ProductMeta {
  final DateTime createdAt;
  final DateTime updatedAt;
  final String qrCode;
  final String barcode;

  ProductMeta({required this.createdAt, required this.updatedAt, required this.qrCode, required this.barcode});


    factory ProductMeta.fromJson(
    Map<String, dynamic> json,
  ) => _$ProductMetaFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ProductMetaToJson(this);

}


      // "meta": {
      //   "createdAt": "2025-04-30T09:41:02.053Z",
      //   "updatedAt": "2025-04-30T09:41:02.053Z",
      //   "barcode": "5784719087687",
      //   "qrCode": "https://cdn.dummyjson.com/public/qr-code.png"
      // },