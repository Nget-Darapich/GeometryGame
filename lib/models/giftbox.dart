import 'package:flutter/foundation.dart';

/// The solid a box level shows (levels 9-15): a rectangular box
/// (`length`, `width`, `height`) or a round box (`radius`, `height`).
///
/// A level is a box when it has `length` and `width`, and a cylinder when it
/// has `radius`. The wrapping-paper levels (1-8) carry an empty giftbox.
@immutable
class Giftbox {
  const Giftbox({this.length, this.width, this.height, this.radius});

  factory Giftbox.fromJson(Map<String, dynamic> json) {
    double? read(String key) => (json[key] as num?)?.toDouble();
    return Giftbox(
      length: read('length'),
      width: read('width'),
      height: read('height'),
      radius: read('radius'),
    );
  }

  final double? length;
  final double? width;
  final double? height;
  final double? radius;

  bool get isCylinder => radius != null;
  bool get isBox => length != null && width != null;
  bool get hasSizes => height != null && (isCylinder || isBox);
}
