// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'adiah.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Adiah _$AdiahFromJson(Map<String, dynamic> json) {
  return _Adiah.fromJson(json);
}

/// @nodoc
mixin _$Adiah {
  String? get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get text => throw _privateConstructorUsedError;

  /// Serializes this Adiah to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Adiah
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdiahCopyWith<Adiah> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdiahCopyWith<$Res> {
  factory $AdiahCopyWith(Adiah value, $Res Function(Adiah) then) =
      _$AdiahCopyWithImpl<$Res, Adiah>;
  @useResult
  $Res call({String? id, String title, String text});
}

/// @nodoc
class _$AdiahCopyWithImpl<$Res, $Val extends Adiah>
    implements $AdiahCopyWith<$Res> {
  _$AdiahCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Adiah
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = freezed, Object? title = null, Object? text = null}) {
    return _then(
      _value.copyWith(
            id:
                freezed == id
                    ? _value.id
                    : id // ignore: cast_nullable_to_non_nullable
                        as String?,
            title:
                null == title
                    ? _value.title
                    : title // ignore: cast_nullable_to_non_nullable
                        as String,
            text:
                null == text
                    ? _value.text
                    : text // ignore: cast_nullable_to_non_nullable
                        as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdiahImplCopyWith<$Res> implements $AdiahCopyWith<$Res> {
  factory _$$AdiahImplCopyWith(
    _$AdiahImpl value,
    $Res Function(_$AdiahImpl) then,
  ) = __$$AdiahImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? id, String title, String text});
}

/// @nodoc
class __$$AdiahImplCopyWithImpl<$Res>
    extends _$AdiahCopyWithImpl<$Res, _$AdiahImpl>
    implements _$$AdiahImplCopyWith<$Res> {
  __$$AdiahImplCopyWithImpl(
    _$AdiahImpl _value,
    $Res Function(_$AdiahImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Adiah
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = freezed, Object? title = null, Object? text = null}) {
    return _then(
      _$AdiahImpl(
        id:
            freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                    as String?,
        title:
            null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                    as String,
        text:
            null == text
                ? _value.text
                : text // ignore: cast_nullable_to_non_nullable
                    as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdiahImpl implements _Adiah {
  _$AdiahImpl({this.id, required this.title, required this.text});

  factory _$AdiahImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdiahImplFromJson(json);

  @override
  final String? id;
  @override
  final String title;
  @override
  final String text;

  @override
  String toString() {
    return 'Adiah(id: $id, title: $title, text: $text)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdiahImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.text, text) || other.text == text));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, title, text);

  /// Create a copy of Adiah
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdiahImplCopyWith<_$AdiahImpl> get copyWith =>
      __$$AdiahImplCopyWithImpl<_$AdiahImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdiahImplToJson(this);
  }
}

abstract class _Adiah implements Adiah {
  factory _Adiah({
    final String? id,
    required final String title,
    required final String text,
  }) = _$AdiahImpl;

  factory _Adiah.fromJson(Map<String, dynamic> json) = _$AdiahImpl.fromJson;

  @override
  String? get id;
  @override
  String get title;
  @override
  String get text;

  /// Create a copy of Adiah
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdiahImplCopyWith<_$AdiahImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
