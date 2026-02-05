// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'verify_email_req_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VerifyEmailReqModel {

 String get code; String get email;
/// Create a copy of VerifyEmailReqModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VerifyEmailReqModelCopyWith<VerifyEmailReqModel> get copyWith => _$VerifyEmailReqModelCopyWithImpl<VerifyEmailReqModel>(this as VerifyEmailReqModel, _$identity);

  /// Serializes this VerifyEmailReqModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VerifyEmailReqModel&&(identical(other.code, code) || other.code == code)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,email);

@override
String toString() {
  return 'VerifyEmailReqModel(code: $code, email: $email)';
}


}

/// @nodoc
abstract mixin class $VerifyEmailReqModelCopyWith<$Res>  {
  factory $VerifyEmailReqModelCopyWith(VerifyEmailReqModel value, $Res Function(VerifyEmailReqModel) _then) = _$VerifyEmailReqModelCopyWithImpl;
@useResult
$Res call({
 String code, String email
});




}
/// @nodoc
class _$VerifyEmailReqModelCopyWithImpl<$Res>
    implements $VerifyEmailReqModelCopyWith<$Res> {
  _$VerifyEmailReqModelCopyWithImpl(this._self, this._then);

  final VerifyEmailReqModel _self;
  final $Res Function(VerifyEmailReqModel) _then;

/// Create a copy of VerifyEmailReqModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? email = null,}) {
  return _then(_self.copyWith(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [VerifyEmailReqModel].
extension VerifyEmailReqModelPatterns on VerifyEmailReqModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VerifyEmailReqModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VerifyEmailReqModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VerifyEmailReqModel value)  $default,){
final _that = this;
switch (_that) {
case _VerifyEmailReqModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VerifyEmailReqModel value)?  $default,){
final _that = this;
switch (_that) {
case _VerifyEmailReqModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  String email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VerifyEmailReqModel() when $default != null:
return $default(_that.code,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  String email)  $default,) {final _that = this;
switch (_that) {
case _VerifyEmailReqModel():
return $default(_that.code,_that.email);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  String email)?  $default,) {final _that = this;
switch (_that) {
case _VerifyEmailReqModel() when $default != null:
return $default(_that.code,_that.email);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VerifyEmailReqModel implements VerifyEmailReqModel {
  const _VerifyEmailReqModel({required this.code, required this.email});
  factory _VerifyEmailReqModel.fromJson(Map<String, dynamic> json) => _$VerifyEmailReqModelFromJson(json);

@override final  String code;
@override final  String email;

/// Create a copy of VerifyEmailReqModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerifyEmailReqModelCopyWith<_VerifyEmailReqModel> get copyWith => __$VerifyEmailReqModelCopyWithImpl<_VerifyEmailReqModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VerifyEmailReqModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerifyEmailReqModel&&(identical(other.code, code) || other.code == code)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,email);

@override
String toString() {
  return 'VerifyEmailReqModel(code: $code, email: $email)';
}


}

/// @nodoc
abstract mixin class _$VerifyEmailReqModelCopyWith<$Res> implements $VerifyEmailReqModelCopyWith<$Res> {
  factory _$VerifyEmailReqModelCopyWith(_VerifyEmailReqModel value, $Res Function(_VerifyEmailReqModel) _then) = __$VerifyEmailReqModelCopyWithImpl;
@override @useResult
$Res call({
 String code, String email
});




}
/// @nodoc
class __$VerifyEmailReqModelCopyWithImpl<$Res>
    implements _$VerifyEmailReqModelCopyWith<$Res> {
  __$VerifyEmailReqModelCopyWithImpl(this._self, this._then);

  final _VerifyEmailReqModel _self;
  final $Res Function(_VerifyEmailReqModel) _then;

/// Create a copy of VerifyEmailReqModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? email = null,}) {
  return _then(_VerifyEmailReqModel(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
