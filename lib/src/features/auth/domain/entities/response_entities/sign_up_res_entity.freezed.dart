// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sign_up_res_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SignUpResEntity {

 UserEntity get user; String get accessToken; String get refreshToken; DateTime get expiryTime;
/// Create a copy of SignUpResEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignUpResEntityCopyWith<SignUpResEntity> get copyWith => _$SignUpResEntityCopyWithImpl<SignUpResEntity>(this as SignUpResEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignUpResEntity&&(identical(other.user, user) || other.user == user)&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken)&&(identical(other.expiryTime, expiryTime) || other.expiryTime == expiryTime));
}


@override
int get hashCode => Object.hash(runtimeType,user,accessToken,refreshToken,expiryTime);

@override
String toString() {
  return 'SignUpResEntity(user: $user, accessToken: $accessToken, refreshToken: $refreshToken, expiryTime: $expiryTime)';
}


}

/// @nodoc
abstract mixin class $SignUpResEntityCopyWith<$Res>  {
  factory $SignUpResEntityCopyWith(SignUpResEntity value, $Res Function(SignUpResEntity) _then) = _$SignUpResEntityCopyWithImpl;
@useResult
$Res call({
 UserEntity user, String accessToken, String refreshToken, DateTime expiryTime
});


$UserEntityCopyWith<$Res> get user;

}
/// @nodoc
class _$SignUpResEntityCopyWithImpl<$Res>
    implements $SignUpResEntityCopyWith<$Res> {
  _$SignUpResEntityCopyWithImpl(this._self, this._then);

  final SignUpResEntity _self;
  final $Res Function(SignUpResEntity) _then;

/// Create a copy of SignUpResEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = null,Object? accessToken = null,Object? refreshToken = null,Object? expiryTime = null,}) {
  return _then(_self.copyWith(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserEntity,accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,refreshToken: null == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String,expiryTime: null == expiryTime ? _self.expiryTime : expiryTime // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of SignUpResEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEntityCopyWith<$Res> get user {
  
  return $UserEntityCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [SignUpResEntity].
extension SignUpResEntityPatterns on SignUpResEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignUpResEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignUpResEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignUpResEntity value)  $default,){
final _that = this;
switch (_that) {
case _SignUpResEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignUpResEntity value)?  $default,){
final _that = this;
switch (_that) {
case _SignUpResEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UserEntity user,  String accessToken,  String refreshToken,  DateTime expiryTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignUpResEntity() when $default != null:
return $default(_that.user,_that.accessToken,_that.refreshToken,_that.expiryTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UserEntity user,  String accessToken,  String refreshToken,  DateTime expiryTime)  $default,) {final _that = this;
switch (_that) {
case _SignUpResEntity():
return $default(_that.user,_that.accessToken,_that.refreshToken,_that.expiryTime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UserEntity user,  String accessToken,  String refreshToken,  DateTime expiryTime)?  $default,) {final _that = this;
switch (_that) {
case _SignUpResEntity() when $default != null:
return $default(_that.user,_that.accessToken,_that.refreshToken,_that.expiryTime);case _:
  return null;

}
}

}

/// @nodoc


class _SignUpResEntity extends SignUpResEntity {
   _SignUpResEntity({required this.user, required this.accessToken, required this.refreshToken, required this.expiryTime}): super._();
  

@override final  UserEntity user;
@override final  String accessToken;
@override final  String refreshToken;
@override final  DateTime expiryTime;

/// Create a copy of SignUpResEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignUpResEntityCopyWith<_SignUpResEntity> get copyWith => __$SignUpResEntityCopyWithImpl<_SignUpResEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignUpResEntity&&(identical(other.user, user) || other.user == user)&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken)&&(identical(other.expiryTime, expiryTime) || other.expiryTime == expiryTime));
}


@override
int get hashCode => Object.hash(runtimeType,user,accessToken,refreshToken,expiryTime);

@override
String toString() {
  return 'SignUpResEntity(user: $user, accessToken: $accessToken, refreshToken: $refreshToken, expiryTime: $expiryTime)';
}


}

/// @nodoc
abstract mixin class _$SignUpResEntityCopyWith<$Res> implements $SignUpResEntityCopyWith<$Res> {
  factory _$SignUpResEntityCopyWith(_SignUpResEntity value, $Res Function(_SignUpResEntity) _then) = __$SignUpResEntityCopyWithImpl;
@override @useResult
$Res call({
 UserEntity user, String accessToken, String refreshToken, DateTime expiryTime
});


@override $UserEntityCopyWith<$Res> get user;

}
/// @nodoc
class __$SignUpResEntityCopyWithImpl<$Res>
    implements _$SignUpResEntityCopyWith<$Res> {
  __$SignUpResEntityCopyWithImpl(this._self, this._then);

  final _SignUpResEntity _self;
  final $Res Function(_SignUpResEntity) _then;

/// Create a copy of SignUpResEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = null,Object? accessToken = null,Object? refreshToken = null,Object? expiryTime = null,}) {
  return _then(_SignUpResEntity(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserEntity,accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,refreshToken: null == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String,expiryTime: null == expiryTime ? _self.expiryTime : expiryTime // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of SignUpResEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEntityCopyWith<$Res> get user {
  
  return $UserEntityCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

// dart format on
