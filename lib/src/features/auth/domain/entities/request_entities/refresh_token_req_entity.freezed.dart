// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'refresh_token_req_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RefreshTokenReqEntity {

 String get refreshToken;
/// Create a copy of RefreshTokenReqEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RefreshTokenReqEntityCopyWith<RefreshTokenReqEntity> get copyWith => _$RefreshTokenReqEntityCopyWithImpl<RefreshTokenReqEntity>(this as RefreshTokenReqEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RefreshTokenReqEntity&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken));
}


@override
int get hashCode => Object.hash(runtimeType,refreshToken);

@override
String toString() {
  return 'RefreshTokenReqEntity(refreshToken: $refreshToken)';
}


}

/// @nodoc
abstract mixin class $RefreshTokenReqEntityCopyWith<$Res>  {
  factory $RefreshTokenReqEntityCopyWith(RefreshTokenReqEntity value, $Res Function(RefreshTokenReqEntity) _then) = _$RefreshTokenReqEntityCopyWithImpl;
@useResult
$Res call({
 String refreshToken
});




}
/// @nodoc
class _$RefreshTokenReqEntityCopyWithImpl<$Res>
    implements $RefreshTokenReqEntityCopyWith<$Res> {
  _$RefreshTokenReqEntityCopyWithImpl(this._self, this._then);

  final RefreshTokenReqEntity _self;
  final $Res Function(RefreshTokenReqEntity) _then;

/// Create a copy of RefreshTokenReqEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? refreshToken = null,}) {
  return _then(_self.copyWith(
refreshToken: null == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RefreshTokenReqEntity].
extension RefreshTokenReqEntityPatterns on RefreshTokenReqEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RefreshTokenReqEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RefreshTokenReqEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RefreshTokenReqEntity value)  $default,){
final _that = this;
switch (_that) {
case _RefreshTokenReqEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RefreshTokenReqEntity value)?  $default,){
final _that = this;
switch (_that) {
case _RefreshTokenReqEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String refreshToken)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RefreshTokenReqEntity() when $default != null:
return $default(_that.refreshToken);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String refreshToken)  $default,) {final _that = this;
switch (_that) {
case _RefreshTokenReqEntity():
return $default(_that.refreshToken);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String refreshToken)?  $default,) {final _that = this;
switch (_that) {
case _RefreshTokenReqEntity() when $default != null:
return $default(_that.refreshToken);case _:
  return null;

}
}

}

/// @nodoc


class _RefreshTokenReqEntity extends RefreshTokenReqEntity {
   _RefreshTokenReqEntity({required this.refreshToken}): super._();
  

@override final  String refreshToken;

/// Create a copy of RefreshTokenReqEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RefreshTokenReqEntityCopyWith<_RefreshTokenReqEntity> get copyWith => __$RefreshTokenReqEntityCopyWithImpl<_RefreshTokenReqEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshTokenReqEntity&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken));
}


@override
int get hashCode => Object.hash(runtimeType,refreshToken);

@override
String toString() {
  return 'RefreshTokenReqEntity(refreshToken: $refreshToken)';
}


}

/// @nodoc
abstract mixin class _$RefreshTokenReqEntityCopyWith<$Res> implements $RefreshTokenReqEntityCopyWith<$Res> {
  factory _$RefreshTokenReqEntityCopyWith(_RefreshTokenReqEntity value, $Res Function(_RefreshTokenReqEntity) _then) = __$RefreshTokenReqEntityCopyWithImpl;
@override @useResult
$Res call({
 String refreshToken
});




}
/// @nodoc
class __$RefreshTokenReqEntityCopyWithImpl<$Res>
    implements _$RefreshTokenReqEntityCopyWith<$Res> {
  __$RefreshTokenReqEntityCopyWithImpl(this._self, this._then);

  final _RefreshTokenReqEntity _self;
  final $Res Function(_RefreshTokenReqEntity) _then;

/// Create a copy of RefreshTokenReqEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? refreshToken = null,}) {
  return _then(_RefreshTokenReqEntity(
refreshToken: null == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
