// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_res_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoginResModel {

 UserModel get user; String get accessToken; String get refreshToken; DateTime get expiryTime;
/// Create a copy of LoginResModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginResModelCopyWith<LoginResModel> get copyWith => _$LoginResModelCopyWithImpl<LoginResModel>(this as LoginResModel, _$identity);

  /// Serializes this LoginResModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginResModel&&(identical(other.user, user) || other.user == user)&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken)&&(identical(other.expiryTime, expiryTime) || other.expiryTime == expiryTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user,accessToken,refreshToken,expiryTime);

@override
String toString() {
  return 'LoginResModel(user: $user, accessToken: $accessToken, refreshToken: $refreshToken, expiryTime: $expiryTime)';
}


}

/// @nodoc
abstract mixin class $LoginResModelCopyWith<$Res>  {
  factory $LoginResModelCopyWith(LoginResModel value, $Res Function(LoginResModel) _then) = _$LoginResModelCopyWithImpl;
@useResult
$Res call({
 UserModel user, String accessToken, String refreshToken, DateTime expiryTime
});


$UserModelCopyWith<$Res> get user;

}
/// @nodoc
class _$LoginResModelCopyWithImpl<$Res>
    implements $LoginResModelCopyWith<$Res> {
  _$LoginResModelCopyWithImpl(this._self, this._then);

  final LoginResModel _self;
  final $Res Function(LoginResModel) _then;

/// Create a copy of LoginResModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = null,Object? accessToken = null,Object? refreshToken = null,Object? expiryTime = null,}) {
  return _then(_self.copyWith(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,refreshToken: null == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String,expiryTime: null == expiryTime ? _self.expiryTime : expiryTime // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of LoginResModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [LoginResModel].
extension LoginResModelPatterns on LoginResModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoginResModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginResModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoginResModel value)  $default,){
final _that = this;
switch (_that) {
case _LoginResModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoginResModel value)?  $default,){
final _that = this;
switch (_that) {
case _LoginResModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UserModel user,  String accessToken,  String refreshToken,  DateTime expiryTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoginResModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UserModel user,  String accessToken,  String refreshToken,  DateTime expiryTime)  $default,) {final _that = this;
switch (_that) {
case _LoginResModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UserModel user,  String accessToken,  String refreshToken,  DateTime expiryTime)?  $default,) {final _that = this;
switch (_that) {
case _LoginResModel() when $default != null:
return $default(_that.user,_that.accessToken,_that.refreshToken,_that.expiryTime);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _LoginResModel implements LoginResModel {
  const _LoginResModel({required this.user, required this.accessToken, required this.refreshToken, required this.expiryTime});
  factory _LoginResModel.fromJson(Map<String, dynamic> json) => _$LoginResModelFromJson(json);

@override final  UserModel user;
@override final  String accessToken;
@override final  String refreshToken;
@override final  DateTime expiryTime;

/// Create a copy of LoginResModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginResModelCopyWith<_LoginResModel> get copyWith => __$LoginResModelCopyWithImpl<_LoginResModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoginResModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginResModel&&(identical(other.user, user) || other.user == user)&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken)&&(identical(other.expiryTime, expiryTime) || other.expiryTime == expiryTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user,accessToken,refreshToken,expiryTime);

@override
String toString() {
  return 'LoginResModel(user: $user, accessToken: $accessToken, refreshToken: $refreshToken, expiryTime: $expiryTime)';
}


}

/// @nodoc
abstract mixin class _$LoginResModelCopyWith<$Res> implements $LoginResModelCopyWith<$Res> {
  factory _$LoginResModelCopyWith(_LoginResModel value, $Res Function(_LoginResModel) _then) = __$LoginResModelCopyWithImpl;
@override @useResult
$Res call({
 UserModel user, String accessToken, String refreshToken, DateTime expiryTime
});


@override $UserModelCopyWith<$Res> get user;

}
/// @nodoc
class __$LoginResModelCopyWithImpl<$Res>
    implements _$LoginResModelCopyWith<$Res> {
  __$LoginResModelCopyWithImpl(this._self, this._then);

  final _LoginResModel _self;
  final $Res Function(_LoginResModel) _then;

/// Create a copy of LoginResModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = null,Object? accessToken = null,Object? refreshToken = null,Object? expiryTime = null,}) {
  return _then(_LoginResModel(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,refreshToken: null == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String,expiryTime: null == expiryTime ? _self.expiryTime : expiryTime // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of LoginResModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

// dart format on
