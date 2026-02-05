// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'resend_otp_req_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ResendOtpReqEntity {

 String get email;
/// Create a copy of ResendOtpReqEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResendOtpReqEntityCopyWith<ResendOtpReqEntity> get copyWith => _$ResendOtpReqEntityCopyWithImpl<ResendOtpReqEntity>(this as ResendOtpReqEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResendOtpReqEntity&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode => Object.hash(runtimeType,email);

@override
String toString() {
  return 'ResendOtpReqEntity(email: $email)';
}


}

/// @nodoc
abstract mixin class $ResendOtpReqEntityCopyWith<$Res>  {
  factory $ResendOtpReqEntityCopyWith(ResendOtpReqEntity value, $Res Function(ResendOtpReqEntity) _then) = _$ResendOtpReqEntityCopyWithImpl;
@useResult
$Res call({
 String email
});




}
/// @nodoc
class _$ResendOtpReqEntityCopyWithImpl<$Res>
    implements $ResendOtpReqEntityCopyWith<$Res> {
  _$ResendOtpReqEntityCopyWithImpl(this._self, this._then);

  final ResendOtpReqEntity _self;
  final $Res Function(ResendOtpReqEntity) _then;

/// Create a copy of ResendOtpReqEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,}) {
  return _then(_self.copyWith(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ResendOtpReqEntity].
extension ResendOtpReqEntityPatterns on ResendOtpReqEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResendOtpReqEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResendOtpReqEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResendOtpReqEntity value)  $default,){
final _that = this;
switch (_that) {
case _ResendOtpReqEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResendOtpReqEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ResendOtpReqEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResendOtpReqEntity() when $default != null:
return $default(_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String email)  $default,) {final _that = this;
switch (_that) {
case _ResendOtpReqEntity():
return $default(_that.email);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String email)?  $default,) {final _that = this;
switch (_that) {
case _ResendOtpReqEntity() when $default != null:
return $default(_that.email);case _:
  return null;

}
}

}

/// @nodoc


class _ResendOtpReqEntity extends ResendOtpReqEntity {
   _ResendOtpReqEntity({required this.email}): super._();
  

@override final  String email;

/// Create a copy of ResendOtpReqEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResendOtpReqEntityCopyWith<_ResendOtpReqEntity> get copyWith => __$ResendOtpReqEntityCopyWithImpl<_ResendOtpReqEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResendOtpReqEntity&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode => Object.hash(runtimeType,email);

@override
String toString() {
  return 'ResendOtpReqEntity(email: $email)';
}


}

/// @nodoc
abstract mixin class _$ResendOtpReqEntityCopyWith<$Res> implements $ResendOtpReqEntityCopyWith<$Res> {
  factory _$ResendOtpReqEntityCopyWith(_ResendOtpReqEntity value, $Res Function(_ResendOtpReqEntity) _then) = __$ResendOtpReqEntityCopyWithImpl;
@override @useResult
$Res call({
 String email
});




}
/// @nodoc
class __$ResendOtpReqEntityCopyWithImpl<$Res>
    implements _$ResendOtpReqEntityCopyWith<$Res> {
  __$ResendOtpReqEntityCopyWithImpl(this._self, this._then);

  final _ResendOtpReqEntity _self;
  final $Res Function(_ResendOtpReqEntity) _then;

/// Create a copy of ResendOtpReqEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,}) {
  return _then(_ResendOtpReqEntity(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
