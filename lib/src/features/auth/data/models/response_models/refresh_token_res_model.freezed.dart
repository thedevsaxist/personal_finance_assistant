// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'refresh_token_res_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RefreshTokenResModel {

 String get refreshToken; String get accessToken;
/// Create a copy of RefreshTokenResModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RefreshTokenResModelCopyWith<RefreshTokenResModel> get copyWith => _$RefreshTokenResModelCopyWithImpl<RefreshTokenResModel>(this as RefreshTokenResModel, _$identity);

  /// Serializes this RefreshTokenResModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RefreshTokenResModel&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken)&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,refreshToken,accessToken);

@override
String toString() {
  return 'RefreshTokenResModel(refreshToken: $refreshToken, accessToken: $accessToken)';
}


}

/// @nodoc
abstract mixin class $RefreshTokenResModelCopyWith<$Res>  {
  factory $RefreshTokenResModelCopyWith(RefreshTokenResModel value, $Res Function(RefreshTokenResModel) _then) = _$RefreshTokenResModelCopyWithImpl;
@useResult
$Res call({
 String refreshToken, String accessToken
});




}
/// @nodoc
class _$RefreshTokenResModelCopyWithImpl<$Res>
    implements $RefreshTokenResModelCopyWith<$Res> {
  _$RefreshTokenResModelCopyWithImpl(this._self, this._then);

  final RefreshTokenResModel _self;
  final $Res Function(RefreshTokenResModel) _then;

/// Create a copy of RefreshTokenResModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? refreshToken = null,Object? accessToken = null,}) {
  return _then(_self.copyWith(
refreshToken: null == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String,accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RefreshTokenResModel].
extension RefreshTokenResModelPatterns on RefreshTokenResModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RefreshTokenResModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RefreshTokenResModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RefreshTokenResModel value)  $default,){
final _that = this;
switch (_that) {
case _RefreshTokenResModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RefreshTokenResModel value)?  $default,){
final _that = this;
switch (_that) {
case _RefreshTokenResModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String refreshToken,  String accessToken)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RefreshTokenResModel() when $default != null:
return $default(_that.refreshToken,_that.accessToken);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String refreshToken,  String accessToken)  $default,) {final _that = this;
switch (_that) {
case _RefreshTokenResModel():
return $default(_that.refreshToken,_that.accessToken);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String refreshToken,  String accessToken)?  $default,) {final _that = this;
switch (_that) {
case _RefreshTokenResModel() when $default != null:
return $default(_that.refreshToken,_that.accessToken);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RefreshTokenResModel implements RefreshTokenResModel {
  const _RefreshTokenResModel({required this.refreshToken, required this.accessToken});
  factory _RefreshTokenResModel.fromJson(Map<String, dynamic> json) => _$RefreshTokenResModelFromJson(json);

@override final  String refreshToken;
@override final  String accessToken;

/// Create a copy of RefreshTokenResModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RefreshTokenResModelCopyWith<_RefreshTokenResModel> get copyWith => __$RefreshTokenResModelCopyWithImpl<_RefreshTokenResModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RefreshTokenResModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshTokenResModel&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken)&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,refreshToken,accessToken);

@override
String toString() {
  return 'RefreshTokenResModel(refreshToken: $refreshToken, accessToken: $accessToken)';
}


}

/// @nodoc
abstract mixin class _$RefreshTokenResModelCopyWith<$Res> implements $RefreshTokenResModelCopyWith<$Res> {
  factory _$RefreshTokenResModelCopyWith(_RefreshTokenResModel value, $Res Function(_RefreshTokenResModel) _then) = __$RefreshTokenResModelCopyWithImpl;
@override @useResult
$Res call({
 String refreshToken, String accessToken
});




}
/// @nodoc
class __$RefreshTokenResModelCopyWithImpl<$Res>
    implements _$RefreshTokenResModelCopyWith<$Res> {
  __$RefreshTokenResModelCopyWithImpl(this._self, this._then);

  final _RefreshTokenResModel _self;
  final $Res Function(_RefreshTokenResModel) _then;

/// Create a copy of RefreshTokenResModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? refreshToken = null,Object? accessToken = null,}) {
  return _then(_RefreshTokenResModel(
refreshToken: null == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String,accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
