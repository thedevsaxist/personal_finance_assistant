// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sign_up_req_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SignUpReqEntity {

 String get password; String get firstName; String get lastName; String get email; String get phoneNumber; int get age; String get occupation; double get balance;
/// Create a copy of SignUpReqEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignUpReqEntityCopyWith<SignUpReqEntity> get copyWith => _$SignUpReqEntityCopyWithImpl<SignUpReqEntity>(this as SignUpReqEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignUpReqEntity&&(identical(other.password, password) || other.password == password)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.age, age) || other.age == age)&&(identical(other.occupation, occupation) || other.occupation == occupation)&&(identical(other.balance, balance) || other.balance == balance));
}


@override
int get hashCode => Object.hash(runtimeType,password,firstName,lastName,email,phoneNumber,age,occupation,balance);

@override
String toString() {
  return 'SignUpReqEntity(password: $password, firstName: $firstName, lastName: $lastName, email: $email, phoneNumber: $phoneNumber, age: $age, occupation: $occupation, balance: $balance)';
}


}

/// @nodoc
abstract mixin class $SignUpReqEntityCopyWith<$Res>  {
  factory $SignUpReqEntityCopyWith(SignUpReqEntity value, $Res Function(SignUpReqEntity) _then) = _$SignUpReqEntityCopyWithImpl;
@useResult
$Res call({
 String password, String firstName, String lastName, String email, String phoneNumber, int age, String occupation, double balance
});




}
/// @nodoc
class _$SignUpReqEntityCopyWithImpl<$Res>
    implements $SignUpReqEntityCopyWith<$Res> {
  _$SignUpReqEntityCopyWithImpl(this._self, this._then);

  final SignUpReqEntity _self;
  final $Res Function(SignUpReqEntity) _then;

/// Create a copy of SignUpReqEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? password = null,Object? firstName = null,Object? lastName = null,Object? email = null,Object? phoneNumber = null,Object? age = null,Object? occupation = null,Object? balance = null,}) {
  return _then(_self.copyWith(
password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,age: null == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int,occupation: null == occupation ? _self.occupation : occupation // ignore: cast_nullable_to_non_nullable
as String,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [SignUpReqEntity].
extension SignUpReqEntityPatterns on SignUpReqEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignUpReqEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignUpReqEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignUpReqEntity value)  $default,){
final _that = this;
switch (_that) {
case _SignUpReqEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignUpReqEntity value)?  $default,){
final _that = this;
switch (_that) {
case _SignUpReqEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String password,  String firstName,  String lastName,  String email,  String phoneNumber,  int age,  String occupation,  double balance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignUpReqEntity() when $default != null:
return $default(_that.password,_that.firstName,_that.lastName,_that.email,_that.phoneNumber,_that.age,_that.occupation,_that.balance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String password,  String firstName,  String lastName,  String email,  String phoneNumber,  int age,  String occupation,  double balance)  $default,) {final _that = this;
switch (_that) {
case _SignUpReqEntity():
return $default(_that.password,_that.firstName,_that.lastName,_that.email,_that.phoneNumber,_that.age,_that.occupation,_that.balance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String password,  String firstName,  String lastName,  String email,  String phoneNumber,  int age,  String occupation,  double balance)?  $default,) {final _that = this;
switch (_that) {
case _SignUpReqEntity() when $default != null:
return $default(_that.password,_that.firstName,_that.lastName,_that.email,_that.phoneNumber,_that.age,_that.occupation,_that.balance);case _:
  return null;

}
}

}

/// @nodoc


class _SignUpReqEntity extends SignUpReqEntity {
   _SignUpReqEntity({required this.password, required this.firstName, required this.lastName, required this.email, required this.phoneNumber, required this.age, required this.occupation, required this.balance}): super._();
  

@override final  String password;
@override final  String firstName;
@override final  String lastName;
@override final  String email;
@override final  String phoneNumber;
@override final  int age;
@override final  String occupation;
@override final  double balance;

/// Create a copy of SignUpReqEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignUpReqEntityCopyWith<_SignUpReqEntity> get copyWith => __$SignUpReqEntityCopyWithImpl<_SignUpReqEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignUpReqEntity&&(identical(other.password, password) || other.password == password)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.age, age) || other.age == age)&&(identical(other.occupation, occupation) || other.occupation == occupation)&&(identical(other.balance, balance) || other.balance == balance));
}


@override
int get hashCode => Object.hash(runtimeType,password,firstName,lastName,email,phoneNumber,age,occupation,balance);

@override
String toString() {
  return 'SignUpReqEntity(password: $password, firstName: $firstName, lastName: $lastName, email: $email, phoneNumber: $phoneNumber, age: $age, occupation: $occupation, balance: $balance)';
}


}

/// @nodoc
abstract mixin class _$SignUpReqEntityCopyWith<$Res> implements $SignUpReqEntityCopyWith<$Res> {
  factory _$SignUpReqEntityCopyWith(_SignUpReqEntity value, $Res Function(_SignUpReqEntity) _then) = __$SignUpReqEntityCopyWithImpl;
@override @useResult
$Res call({
 String password, String firstName, String lastName, String email, String phoneNumber, int age, String occupation, double balance
});




}
/// @nodoc
class __$SignUpReqEntityCopyWithImpl<$Res>
    implements _$SignUpReqEntityCopyWith<$Res> {
  __$SignUpReqEntityCopyWithImpl(this._self, this._then);

  final _SignUpReqEntity _self;
  final $Res Function(_SignUpReqEntity) _then;

/// Create a copy of SignUpReqEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? password = null,Object? firstName = null,Object? lastName = null,Object? email = null,Object? phoneNumber = null,Object? age = null,Object? occupation = null,Object? balance = null,}) {
  return _then(_SignUpReqEntity(
password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,age: null == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int,occupation: null == occupation ? _self.occupation : occupation // ignore: cast_nullable_to_non_nullable
as String,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
