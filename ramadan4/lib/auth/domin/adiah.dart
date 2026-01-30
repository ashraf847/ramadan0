import 'package:freezed_annotation/freezed_annotation.dart';

part 'adiah.freezed.dart';
part 'adiah.g.dart';


@freezed
class Adiah with _$Adiah {
  factory Adiah({
    String? id,
    required String title,
    required String text, 
  }) = _Adiah;

  factory Adiah.fromJson(Map<String, dynamic> json) =>
      _$AdiahFromJson(json);
}
