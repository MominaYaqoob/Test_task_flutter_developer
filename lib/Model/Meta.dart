import 'dart:convert';

/// createdAt : "2025-04-30T09:41:02.053Z"
/// updatedAt : "2025-04-30T09:41:02.053Z"
/// barcode : "5784719087687"
/// qrCode : "https://cdn.dummyjson.com/public/qr-code.png"

Meta metaFromJson(String str) => Meta.fromJson(json.decode(str));
String metaToJson(Meta data) => json.encode(data.toJson());
class Meta {
  Meta({
      String? createdAt, 
      String? updatedAt, 
      String? barcode, 
      String? qrCode,}){
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _barcode = barcode;
    _qrCode = qrCode;
}

  Meta.fromJson(dynamic json) {
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
    _barcode = json['barcode'];
    _qrCode = json['qrCode'];
  }
  String? _createdAt;
  String? _updatedAt;
  String? _barcode;
  String? _qrCode;
Meta copyWith({  String? createdAt,
  String? updatedAt,
  String? barcode,
  String? qrCode,
}) => Meta(  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
  barcode: barcode ?? _barcode,
  qrCode: qrCode ?? _qrCode,
);
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  String? get barcode => _barcode;
  String? get qrCode => _qrCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['createdAt'] = _createdAt;
    map['updatedAt'] = _updatedAt;
    map['barcode'] = _barcode;
    map['qrCode'] = _qrCode;
    return map;
  }

}