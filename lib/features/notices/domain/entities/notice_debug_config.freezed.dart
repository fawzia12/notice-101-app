// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_debug_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeDebugConfig {

 bool get failNextLoadOnce; bool get failNextSaveOnce; bool get simulateEmpty; bool get fastDelay;
/// Create a copy of NoticeDebugConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeDebugConfigCopyWith<NoticeDebugConfig> get copyWith => _$NoticeDebugConfigCopyWithImpl<NoticeDebugConfig>(this as NoticeDebugConfig, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeDebugConfig&&(identical(other.failNextLoadOnce, failNextLoadOnce) || other.failNextLoadOnce == failNextLoadOnce)&&(identical(other.failNextSaveOnce, failNextSaveOnce) || other.failNextSaveOnce == failNextSaveOnce)&&(identical(other.simulateEmpty, simulateEmpty) || other.simulateEmpty == simulateEmpty)&&(identical(other.fastDelay, fastDelay) || other.fastDelay == fastDelay));
}


@override
int get hashCode => Object.hash(runtimeType,failNextLoadOnce,failNextSaveOnce,simulateEmpty,fastDelay);

@override
String toString() {
  return 'NoticeDebugConfig(failNextLoadOnce: $failNextLoadOnce, failNextSaveOnce: $failNextSaveOnce, simulateEmpty: $simulateEmpty, fastDelay: $fastDelay)';
}


}

/// @nodoc
abstract mixin class $NoticeDebugConfigCopyWith<$Res>  {
  factory $NoticeDebugConfigCopyWith(NoticeDebugConfig value, $Res Function(NoticeDebugConfig) _then) = _$NoticeDebugConfigCopyWithImpl;
@useResult
$Res call({
 bool failNextLoadOnce, bool failNextSaveOnce, bool simulateEmpty, bool fastDelay
});




}
/// @nodoc
class _$NoticeDebugConfigCopyWithImpl<$Res>
    implements $NoticeDebugConfigCopyWith<$Res> {
  _$NoticeDebugConfigCopyWithImpl(this._self, this._then);

  final NoticeDebugConfig _self;
  final $Res Function(NoticeDebugConfig) _then;

/// Create a copy of NoticeDebugConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? failNextLoadOnce = null,Object? failNextSaveOnce = null,Object? simulateEmpty = null,Object? fastDelay = null,}) {
  return _then(_self.copyWith(
failNextLoadOnce: null == failNextLoadOnce ? _self.failNextLoadOnce : failNextLoadOnce // ignore: cast_nullable_to_non_nullable
as bool,failNextSaveOnce: null == failNextSaveOnce ? _self.failNextSaveOnce : failNextSaveOnce // ignore: cast_nullable_to_non_nullable
as bool,simulateEmpty: null == simulateEmpty ? _self.simulateEmpty : simulateEmpty // ignore: cast_nullable_to_non_nullable
as bool,fastDelay: null == fastDelay ? _self.fastDelay : fastDelay // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeDebugConfig].
extension NoticeDebugConfigPatterns on NoticeDebugConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeDebugConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeDebugConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeDebugConfig value)  $default,){
final _that = this;
switch (_that) {
case _NoticeDebugConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeDebugConfig value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeDebugConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool failNextLoadOnce,  bool failNextSaveOnce,  bool simulateEmpty,  bool fastDelay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeDebugConfig() when $default != null:
return $default(_that.failNextLoadOnce,_that.failNextSaveOnce,_that.simulateEmpty,_that.fastDelay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool failNextLoadOnce,  bool failNextSaveOnce,  bool simulateEmpty,  bool fastDelay)  $default,) {final _that = this;
switch (_that) {
case _NoticeDebugConfig():
return $default(_that.failNextLoadOnce,_that.failNextSaveOnce,_that.simulateEmpty,_that.fastDelay);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool failNextLoadOnce,  bool failNextSaveOnce,  bool simulateEmpty,  bool fastDelay)?  $default,) {final _that = this;
switch (_that) {
case _NoticeDebugConfig() when $default != null:
return $default(_that.failNextLoadOnce,_that.failNextSaveOnce,_that.simulateEmpty,_that.fastDelay);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeDebugConfig implements NoticeDebugConfig {
  const _NoticeDebugConfig({this.failNextLoadOnce = false, this.failNextSaveOnce = false, this.simulateEmpty = false, this.fastDelay = false});
  

@override@JsonKey() final  bool failNextLoadOnce;
@override@JsonKey() final  bool failNextSaveOnce;
@override@JsonKey() final  bool simulateEmpty;
@override@JsonKey() final  bool fastDelay;

/// Create a copy of NoticeDebugConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeDebugConfigCopyWith<_NoticeDebugConfig> get copyWith => __$NoticeDebugConfigCopyWithImpl<_NoticeDebugConfig>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeDebugConfig&&(identical(other.failNextLoadOnce, failNextLoadOnce) || other.failNextLoadOnce == failNextLoadOnce)&&(identical(other.failNextSaveOnce, failNextSaveOnce) || other.failNextSaveOnce == failNextSaveOnce)&&(identical(other.simulateEmpty, simulateEmpty) || other.simulateEmpty == simulateEmpty)&&(identical(other.fastDelay, fastDelay) || other.fastDelay == fastDelay));
}


@override
int get hashCode => Object.hash(runtimeType,failNextLoadOnce,failNextSaveOnce,simulateEmpty,fastDelay);

@override
String toString() {
  return 'NoticeDebugConfig(failNextLoadOnce: $failNextLoadOnce, failNextSaveOnce: $failNextSaveOnce, simulateEmpty: $simulateEmpty, fastDelay: $fastDelay)';
}


}

/// @nodoc
abstract mixin class _$NoticeDebugConfigCopyWith<$Res> implements $NoticeDebugConfigCopyWith<$Res> {
  factory _$NoticeDebugConfigCopyWith(_NoticeDebugConfig value, $Res Function(_NoticeDebugConfig) _then) = __$NoticeDebugConfigCopyWithImpl;
@override @useResult
$Res call({
 bool failNextLoadOnce, bool failNextSaveOnce, bool simulateEmpty, bool fastDelay
});




}
/// @nodoc
class __$NoticeDebugConfigCopyWithImpl<$Res>
    implements _$NoticeDebugConfigCopyWith<$Res> {
  __$NoticeDebugConfigCopyWithImpl(this._self, this._then);

  final _NoticeDebugConfig _self;
  final $Res Function(_NoticeDebugConfig) _then;

/// Create a copy of NoticeDebugConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failNextLoadOnce = null,Object? failNextSaveOnce = null,Object? simulateEmpty = null,Object? fastDelay = null,}) {
  return _then(_NoticeDebugConfig(
failNextLoadOnce: null == failNextLoadOnce ? _self.failNextLoadOnce : failNextLoadOnce // ignore: cast_nullable_to_non_nullable
as bool,failNextSaveOnce: null == failNextSaveOnce ? _self.failNextSaveOnce : failNextSaveOnce // ignore: cast_nullable_to_non_nullable
as bool,simulateEmpty: null == simulateEmpty ? _self.simulateEmpty : simulateEmpty // ignore: cast_nullable_to_non_nullable
as bool,fastDelay: null == fastDelay ? _self.fastDelay : fastDelay // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
