// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reset_password_req_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ResetPasswordReqEntity {

 String get code; String get email; String get newPassword;
/// Create a copy of ResetPasswordReqEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResetPasswordReqEntityCopyWith<ResetPasswordReqEntity> get copyWith => _$ResetPasswordReqEntityCopyWithImpl<ResetPasswordReqEntity>(this as ResetPasswordReqEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetPasswordReqEntity&&(identical(other.code, code) || other.code == code)&&(identical(other.email, email) || other.email == email)&&(identical(other.newPassword, newPassword) || other.newPassword == newPassword));
}


@override
int get hashCode => Object.hash(runtimeType,code,email,newPassword);

@override
String toString() {
  return 'ResetPasswordReqEntity(code: $code, email: $email, newPassword: $newPassword)';
}


}

/// @nodoc
abstract mixin class $ResetPasswordReqEntityCopyWith<$Res>  {
  factory $ResetPasswordReqEntityCopyWith(ResetPasswordReqEntity value, $Res Function(ResetPasswordReqEntity) _then) = _$ResetPasswordReqEntityCopyWithImpl;
@useResult
$Res call({
 String code, String email, String newPassword
});




}
/// @nodoc
class _$ResetPasswordReqEntityCopyWithImpl<$Res>
    implements $ResetPasswordReqEntityCopyWith<$Res> {
  _$ResetPasswordReqEntityCopyWithImpl(this._self, this._then);

  final ResetPasswordReqEntity _self;
  final $Res Function(ResetPasswordReqEntity) _then;

/// Create a copy of ResetPasswordReqEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? email = null,Object? newPassword = null,}) {
  return _then(_self.copyWith(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,newPassword: null == newPassword ? _self.newPassword : newPassword // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ResetPasswordReqEntity].
extension ResetPasswordReqEntityPatterns on ResetPasswordReqEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResetPasswordReqEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResetPasswordReqEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResetPasswordReqEntity value)  $default,){
final _that = this;
switch (_that) {
case _ResetPasswordReqEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResetPasswordReqEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ResetPasswordReqEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  String email,  String newPassword)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResetPasswordReqEntity() when $default != null:
return $default(_that.code,_that.email,_that.newPassword);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  String email,  String newPassword)  $default,) {final _that = this;
switch (_that) {
case _ResetPasswordReqEntity():
return $default(_that.code,_that.email,_that.newPassword);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  String email,  String newPassword)?  $default,) {final _that = this;
switch (_that) {
case _ResetPasswordReqEntity() when $default != null:
return $default(_that.code,_that.email,_that.newPassword);case _:
  return null;

}
}

}

/// @nodoc


class _ResetPasswordReqEntity extends ResetPasswordReqEntity {
   _ResetPasswordReqEntity({required this.code, required this.email, required this.newPassword}): super._();
  

@override final  String code;
@override final  String email;
@override final  String newPassword;

/// Create a copy of ResetPasswordReqEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResetPasswordReqEntityCopyWith<_ResetPasswordReqEntity> get copyWith => __$ResetPasswordReqEntityCopyWithImpl<_ResetPasswordReqEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetPasswordReqEntity&&(identical(other.code, code) || other.code == code)&&(identical(other.email, email) || other.email == email)&&(identical(other.newPassword, newPassword) || other.newPassword == newPassword));
}


@override
int get hashCode => Object.hash(runtimeType,code,email,newPassword);

@override
String toString() {
  return 'ResetPasswordReqEntity(code: $code, email: $email, newPassword: $newPassword)';
}


}

/// @nodoc
abstract mixin class _$ResetPasswordReqEntityCopyWith<$Res> implements $ResetPasswordReqEntityCopyWith<$Res> {
  factory _$ResetPasswordReqEntityCopyWith(_ResetPasswordReqEntity value, $Res Function(_ResetPasswordReqEntity) _then) = __$ResetPasswordReqEntityCopyWithImpl;
@override @useResult
$Res call({
 String code, String email, String newPassword
});




}
/// @nodoc
class __$ResetPasswordReqEntityCopyWithImpl<$Res>
    implements _$ResetPasswordReqEntityCopyWith<$Res> {
  __$ResetPasswordReqEntityCopyWithImpl(this._self, this._then);

  final _ResetPasswordReqEntity _self;
  final $Res Function(_ResetPasswordReqEntity) _then;

/// Create a copy of ResetPasswordReqEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? email = null,Object? newPassword = null,}) {
  return _then(_ResetPasswordReqEntity(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,newPassword: null == newPassword ? _self.newPassword : newPassword // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
