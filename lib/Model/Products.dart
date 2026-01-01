import 'Dimensions.dart';
import 'Reviews.dart';
import 'Meta.dart';
import 'dart:convert';

/// id : 1
/// title : "Essence Mascara Lash Princess"
/// description : "The Essence Mascara Lash Princess is a popular mascara known for its volumizing and lengthening effects. Achieve dramatic lashes with this long-lasting and cruelty-free formula."
/// category : "beauty"
/// price : 9.99
/// discountPercentage : 10.48
/// rating : 2.56
/// stock : 99
/// tags : ["beauty","mascara"]
/// brand : "Essence"
/// sku : "BEA-ESS-ESS-001"
/// weight : 4
/// dimensions : {"width":15.14,"height":13.08,"depth":22.99}
/// warrantyInformation : "1 week warranty"
/// shippingInformation : "Ships in 3-5 business days"
/// availabilityStatus : "In Stock"
/// reviews : [{"rating":3,"comment":"Would not recommend!","date":"2025-04-30T09:41:02.053Z","reviewerName":"Eleanor Collins","reviewerEmail":"eleanor.collins@x.dummyjson.com"},{"rating":4,"comment":"Very satisfied!","date":"2025-04-30T09:41:02.053Z","reviewerName":"Lucas Gordon","reviewerEmail":"lucas.gordon@x.dummyjson.com"},{"rating":5,"comment":"Highly impressed!","date":"2025-04-30T09:41:02.053Z","reviewerName":"Eleanor Collins","reviewerEmail":"eleanor.collins@x.dummyjson.com"}]
/// returnPolicy : "No return policy"
/// minimumOrderQuantity : 48
/// meta : {"createdAt":"2025-04-30T09:41:02.053Z","updatedAt":"2025-04-30T09:41:02.053Z","barcode":"5784719087687","qrCode":"https://cdn.dummyjson.com/public/qr-code.png"}
/// images : ["https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/1.webp"]
/// thumbnail : "https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/thumbnail.webp"

Products productsFromJson(String str) => Products.fromJson(json.decode(str));
String productsToJson(Products data) => json.encode(data.toJson());
class Products {
  Products({
      num? id, 
      String? title, 
      String? description, 
      String? category, 
      num? price, 
      num? discountPercentage, 
      num? rating, 
      num? stock, 
      List<String>? tags, 
      String? brand, 
      String? sku, 
      num? weight, 
      Dimensions? dimensions, 
      String? warrantyInformation, 
      String? shippingInformation, 
      String? availabilityStatus, 
      List<Reviews>? reviews, 
      String? returnPolicy, 
      num? minimumOrderQuantity, 
      Meta? meta, 
      List<String>? images, 
      String? thumbnail,}){
    _id = id;
    _title = title;
    _description = description;
    _category = category;
    _price = price;
    _discountPercentage = discountPercentage;
    _rating = rating;
    _stock = stock;
    _tags = tags;
    _brand = brand;
    _sku = sku;
    _weight = weight;
    _dimensions = dimensions;
    _warrantyInformation = warrantyInformation;
    _shippingInformation = shippingInformation;
    _availabilityStatus = availabilityStatus;
    _reviews = reviews;
    _returnPolicy = returnPolicy;
    _minimumOrderQuantity = minimumOrderQuantity;
    _meta = meta;
    _images = images;
    _thumbnail = thumbnail;
}

  Products.fromJson(dynamic json) {
    _id = json['id'];
    _title = json['title'];
    _description = json['description'];
    _category = json['category'];
    _price = json['price'];
    _discountPercentage = json['discountPercentage'];
    _rating = json['rating'];
    _stock = json['stock'];
    _tags = json['tags'] != null ? json['tags'].cast<String>() : [];
    _brand = json['brand'];
    _sku = json['sku'];
    _weight = json['weight'];
    _dimensions = json['dimensions'] != null ? Dimensions.fromJson(json['dimensions']) : null;
    _warrantyInformation = json['warrantyInformation'];
    _shippingInformation = json['shippingInformation'];
    _availabilityStatus = json['availabilityStatus'];
    if (json['reviews'] != null) {
      _reviews = [];
      json['reviews'].forEach((v) {
        _reviews?.add(Reviews.fromJson(v));
      });
    }
    _returnPolicy = json['returnPolicy'];
    _minimumOrderQuantity = json['minimumOrderQuantity'];
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
    _images = json['images'] != null ? json['images'].cast<String>() : [];
    _thumbnail = json['thumbnail'];
  }
  num? _id;
  String? _title;
  String? _description;
  String? _category;
  num? _price;
  num? _discountPercentage;
  num? _rating;
  num? _stock;
  List<String>? _tags;
  String? _brand;
  String? _sku;
  num? _weight;
  Dimensions? _dimensions;
  String? _warrantyInformation;
  String? _shippingInformation;
  String? _availabilityStatus;
  List<Reviews>? _reviews;
  String? _returnPolicy;
  num? _minimumOrderQuantity;
  Meta? _meta;
  List<String>? _images;
  String? _thumbnail;
Products copyWith({  num? id,
  String? title,
  String? description,
  String? category,
  num? price,
  num? discountPercentage,
  num? rating,
  num? stock,
  List<String>? tags,
  String? brand,
  String? sku,
  num? weight,
  Dimensions? dimensions,
  String? warrantyInformation,
  String? shippingInformation,
  String? availabilityStatus,
  List<Reviews>? reviews,
  String? returnPolicy,
  num? minimumOrderQuantity,
  Meta? meta,
  List<String>? images,
  String? thumbnail,
}) => Products(  id: id ?? _id,
  title: title ?? _title,
  description: description ?? _description,
  category: category ?? _category,
  price: price ?? _price,
  discountPercentage: discountPercentage ?? _discountPercentage,
  rating: rating ?? _rating,
  stock: stock ?? _stock,
  tags: tags ?? _tags,
  brand: brand ?? _brand,
  sku: sku ?? _sku,
  weight: weight ?? _weight,
  dimensions: dimensions ?? _dimensions,
  warrantyInformation: warrantyInformation ?? _warrantyInformation,
  shippingInformation: shippingInformation ?? _shippingInformation,
  availabilityStatus: availabilityStatus ?? _availabilityStatus,
  reviews: reviews ?? _reviews,
  returnPolicy: returnPolicy ?? _returnPolicy,
  minimumOrderQuantity: minimumOrderQuantity ?? _minimumOrderQuantity,
  meta: meta ?? _meta,
  images: images ?? _images,
  thumbnail: thumbnail ?? _thumbnail,
);
  num? get id => _id;
  String? get title => _title;
  String? get description => _description;
  String? get category => _category;
  num? get price => _price;
  num? get discountPercentage => _discountPercentage;
  num? get rating => _rating;
  num? get stock => _stock;
  List<String>? get tags => _tags;
  String? get brand => _brand;
  String? get sku => _sku;
  num? get weight => _weight;
  Dimensions? get dimensions => _dimensions;
  String? get warrantyInformation => _warrantyInformation;
  String? get shippingInformation => _shippingInformation;
  String? get availabilityStatus => _availabilityStatus;
  List<Reviews>? get reviews => _reviews;
  String? get returnPolicy => _returnPolicy;
  num? get minimumOrderQuantity => _minimumOrderQuantity;
  Meta? get meta => _meta;
  List<String>? get images => _images;
  String? get thumbnail => _thumbnail;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['title'] = _title;
    map['description'] = _description;
    map['category'] = _category;
    map['price'] = _price;
    map['discountPercentage'] = _discountPercentage;
    map['rating'] = _rating;
    map['stock'] = _stock;
    map['tags'] = _tags;
    map['brand'] = _brand;
    map['sku'] = _sku;
    map['weight'] = _weight;
    if (_dimensions != null) {
      map['dimensions'] = _dimensions?.toJson();
    }
    map['warrantyInformation'] = _warrantyInformation;
    map['shippingInformation'] = _shippingInformation;
    map['availabilityStatus'] = _availabilityStatus;
    if (_reviews != null) {
      map['reviews'] = _reviews?.map((v) => v.toJson()).toList();
    }
    map['returnPolicy'] = _returnPolicy;
    map['minimumOrderQuantity'] = _minimumOrderQuantity;
    if (_meta != null) {
      map['meta'] = _meta?.toJson();
    }
    map['images'] = _images;
    map['thumbnail'] = _thumbnail;
    return map;
  }

}