import 'dart:convert';

/// width : 15.14
/// height : 13.08
/// depth : 22.99

Dimensions dimensionsFromJson(String str) => Dimensions.fromJson(json.decode(str));
String dimensionsToJson(Dimensions data) => json.encode(data.toJson());
class Dimensions {
  Dimensions({
      num? width, 
      num? height, 
      num? depth,}){
    _width = width;
    _height = height;
    _depth = depth;
}

  Dimensions.fromJson(dynamic json) {
    _width = json['width'];
    _height = json['height'];
    _depth = json['depth'];
  }
  num? _width;
  num? _height;
  num? _depth;
Dimensions copyWith({  num? width,
  num? height,
  num? depth,
}) => Dimensions(  width: width ?? _width,
  height: height ?? _height,
  depth: depth ?? _depth,
);
  num? get width => _width;
  num? get height => _height;
  num? get depth => _depth;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['width'] = _width;
    map['height'] = _height;
    map['depth'] = _depth;
    return map;
  }

}