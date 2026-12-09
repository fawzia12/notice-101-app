// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeFeedbackEvent {

 int get sequence; NoticeFeedbackKind get kind; String? get noticeId;
/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<NoticeFeedbackEvent> get copyWith => _$NoticeFeedbackEventCopyWithImpl<NoticeFeedbackEvent>(this as NoticeFeedbackEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeFeedbackEvent&&(identical(other.sequence, sequence) || other.sequence == sequence)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId));
}


@override
int get hashCode => Object.hash(runtimeType,sequence,kind,noticeId);

@override
String toString() {
  return 'NoticeFeedbackEvent(sequence: $sequence, kind: $kind, noticeId: $noticeId)';
}


}

/// @nodoc
abstract mixin class $NoticeFeedbackEventCopyWith<$Res>  {
  factory $NoticeFeedbackEventCopyWith(NoticeFeedbackEvent value, $Res Function(NoticeFeedbackEvent) _then) = _$NoticeFeedbackEventCopyWithImpl;
@useResult
$Res call({
 int sequence, NoticeFeedbackKind kind, String? noticeId
});




}
/// @nodoc
class _$NoticeFeedbackEventCopyWithImpl<$Res>
    implements $NoticeFeedbackEventCopyWith<$Res> {
  _$NoticeFeedbackEventCopyWithImpl(this._self, this._then);

  final NoticeFeedbackEvent _self;
  final $Res Function(NoticeFeedbackEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sequence = null,Object? kind = null,Object? noticeId = freezed,}) {
  return _then(_self.copyWith(
sequence: null == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackKind,noticeId: freezed == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeFeedbackEvent].
extension NoticeFeedbackEventPatterns on NoticeFeedbackEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeFeedbackEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeFeedbackEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeFeedbackEvent value)  $default,){
final _that = this;
switch (_that) {
case _NoticeFeedbackEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeFeedbackEvent value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeFeedbackEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int sequence,  NoticeFeedbackKind kind,  String? noticeId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeFeedbackEvent() when $default != null:
return $default(_that.sequence,_that.kind,_that.noticeId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int sequence,  NoticeFeedbackKind kind,  String? noticeId)  $default,) {final _that = this;
switch (_that) {
case _NoticeFeedbackEvent():
return $default(_that.sequence,_that.kind,_that.noticeId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int sequence,  NoticeFeedbackKind kind,  String? noticeId)?  $default,) {final _that = this;
switch (_that) {
case _NoticeFeedbackEvent() when $default != null:
return $default(_that.sequence,_that.kind,_that.noticeId);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeFeedbackEvent implements NoticeFeedbackEvent {
  const _NoticeFeedbackEvent({required this.sequence, required this.kind, this.noticeId});
  

@override final  int sequence;
@override final  NoticeFeedbackKind kind;
@override final  String? noticeId;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeFeedbackEventCopyWith<_NoticeFeedbackEvent> get copyWith => __$NoticeFeedbackEventCopyWithImpl<_NoticeFeedbackEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeFeedbackEvent&&(identical(other.sequence, sequence) || other.sequence == sequence)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId));
}


@override
int get hashCode => Object.hash(runtimeType,sequence,kind,noticeId);

@override
String toString() {
  return 'NoticeFeedbackEvent(sequence: $sequence, kind: $kind, noticeId: $noticeId)';
}


}

/// @nodoc
abstract mixin class _$NoticeFeedbackEventCopyWith<$Res> implements $NoticeFeedbackEventCopyWith<$Res> {
  factory _$NoticeFeedbackEventCopyWith(_NoticeFeedbackEvent value, $Res Function(_NoticeFeedbackEvent) _then) = __$NoticeFeedbackEventCopyWithImpl;
@override @useResult
$Res call({
 int sequence, NoticeFeedbackKind kind, String? noticeId
});




}
/// @nodoc
class __$NoticeFeedbackEventCopyWithImpl<$Res>
    implements _$NoticeFeedbackEventCopyWith<$Res> {
  __$NoticeFeedbackEventCopyWithImpl(this._self, this._then);

  final _NoticeFeedbackEvent _self;
  final $Res Function(_NoticeFeedbackEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sequence = null,Object? kind = null,Object? noticeId = freezed,}) {
  return _then(_NoticeFeedbackEvent(
sequence: null == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackKind,noticeId: freezed == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$NoticesViewState {

 List<Notice> get notices; NoticeFilter get activeFilter; String? get expandedNoticeId; Set<String> get inFlightNoticeIds; bool get isMarkingAllRead; NoticeFeedbackEvent? get feedback;
/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesViewStateCopyWith<NoticesViewState> get copyWith => _$NoticesViewStateCopyWithImpl<NoticesViewState>(this as NoticesViewState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesViewState&&const DeepCollectionEquality().equals(other.notices, notices)&&(identical(other.activeFilter, activeFilter) || other.activeFilter == activeFilter)&&(identical(other.expandedNoticeId, expandedNoticeId) || other.expandedNoticeId == expandedNoticeId)&&const DeepCollectionEquality().equals(other.inFlightNoticeIds, inFlightNoticeIds)&&(identical(other.isMarkingAllRead, isMarkingAllRead) || other.isMarkingAllRead == isMarkingAllRead)&&(identical(other.feedback, feedback) || other.feedback == feedback));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(notices),activeFilter,expandedNoticeId,const DeepCollectionEquality().hash(inFlightNoticeIds),isMarkingAllRead,feedback);

@override
String toString() {
  return 'NoticesViewState(notices: $notices, activeFilter: $activeFilter, expandedNoticeId: $expandedNoticeId, inFlightNoticeIds: $inFlightNoticeIds, isMarkingAllRead: $isMarkingAllRead, feedback: $feedback)';
}


}

/// @nodoc
abstract mixin class $NoticesViewStateCopyWith<$Res>  {
  factory $NoticesViewStateCopyWith(NoticesViewState value, $Res Function(NoticesViewState) _then) = _$NoticesViewStateCopyWithImpl;
@useResult
$Res call({
 List<Notice> notices, NoticeFilter activeFilter, String? expandedNoticeId, Set<String> inFlightNoticeIds, bool isMarkingAllRead, NoticeFeedbackEvent? feedback
});


$NoticeFeedbackEventCopyWith<$Res>? get feedback;

}
/// @nodoc
class _$NoticesViewStateCopyWithImpl<$Res>
    implements $NoticesViewStateCopyWith<$Res> {
  _$NoticesViewStateCopyWithImpl(this._self, this._then);

  final NoticesViewState _self;
  final $Res Function(NoticesViewState) _then;

/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? activeFilter = null,Object? expandedNoticeId = freezed,Object? inFlightNoticeIds = null,Object? isMarkingAllRead = null,Object? feedback = freezed,}) {
  return _then(_self.copyWith(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,activeFilter: null == activeFilter ? _self.activeFilter : activeFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedNoticeId: freezed == expandedNoticeId ? _self.expandedNoticeId : expandedNoticeId // ignore: cast_nullable_to_non_nullable
as String?,inFlightNoticeIds: null == inFlightNoticeIds ? _self.inFlightNoticeIds : inFlightNoticeIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackEvent?,
  ));
}
/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $NoticeFeedbackEventCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticesViewState].
extension NoticesViewStatePatterns on NoticesViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticesViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesViewState value)  $default,){
final _that = this;
switch (_that) {
case _NoticesViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesViewState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticesViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeFilter activeFilter,  String? expandedNoticeId,  Set<String> inFlightNoticeIds,  bool isMarkingAllRead,  NoticeFeedbackEvent? feedback)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesViewState() when $default != null:
return $default(_that.notices,_that.activeFilter,_that.expandedNoticeId,_that.inFlightNoticeIds,_that.isMarkingAllRead,_that.feedback);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeFilter activeFilter,  String? expandedNoticeId,  Set<String> inFlightNoticeIds,  bool isMarkingAllRead,  NoticeFeedbackEvent? feedback)  $default,) {final _that = this;
switch (_that) {
case _NoticesViewState():
return $default(_that.notices,_that.activeFilter,_that.expandedNoticeId,_that.inFlightNoticeIds,_that.isMarkingAllRead,_that.feedback);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Notice> notices,  NoticeFilter activeFilter,  String? expandedNoticeId,  Set<String> inFlightNoticeIds,  bool isMarkingAllRead,  NoticeFeedbackEvent? feedback)?  $default,) {final _that = this;
switch (_that) {
case _NoticesViewState() when $default != null:
return $default(_that.notices,_that.activeFilter,_that.expandedNoticeId,_that.inFlightNoticeIds,_that.isMarkingAllRead,_that.feedback);case _:
  return null;

}
}

}

/// @nodoc


class _NoticesViewState extends NoticesViewState {
  const _NoticesViewState({required final  List<Notice> notices, this.activeFilter = NoticeFilter.all, this.expandedNoticeId, final  Set<String> inFlightNoticeIds = const <String>{}, this.isMarkingAllRead = false, this.feedback}): _notices = notices,_inFlightNoticeIds = inFlightNoticeIds,super._();
  

 final  List<Notice> _notices;
@override List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

@override@JsonKey() final  NoticeFilter activeFilter;
@override final  String? expandedNoticeId;
 final  Set<String> _inFlightNoticeIds;
@override@JsonKey() Set<String> get inFlightNoticeIds {
  if (_inFlightNoticeIds is EqualUnmodifiableSetView) return _inFlightNoticeIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_inFlightNoticeIds);
}

@override@JsonKey() final  bool isMarkingAllRead;
@override final  NoticeFeedbackEvent? feedback;

/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesViewStateCopyWith<_NoticesViewState> get copyWith => __$NoticesViewStateCopyWithImpl<_NoticesViewState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesViewState&&const DeepCollectionEquality().equals(other._notices, _notices)&&(identical(other.activeFilter, activeFilter) || other.activeFilter == activeFilter)&&(identical(other.expandedNoticeId, expandedNoticeId) || other.expandedNoticeId == expandedNoticeId)&&const DeepCollectionEquality().equals(other._inFlightNoticeIds, _inFlightNoticeIds)&&(identical(other.isMarkingAllRead, isMarkingAllRead) || other.isMarkingAllRead == isMarkingAllRead)&&(identical(other.feedback, feedback) || other.feedback == feedback));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_notices),activeFilter,expandedNoticeId,const DeepCollectionEquality().hash(_inFlightNoticeIds),isMarkingAllRead,feedback);

@override
String toString() {
  return 'NoticesViewState(notices: $notices, activeFilter: $activeFilter, expandedNoticeId: $expandedNoticeId, inFlightNoticeIds: $inFlightNoticeIds, isMarkingAllRead: $isMarkingAllRead, feedback: $feedback)';
}


}

/// @nodoc
abstract mixin class _$NoticesViewStateCopyWith<$Res> implements $NoticesViewStateCopyWith<$Res> {
  factory _$NoticesViewStateCopyWith(_NoticesViewState value, $Res Function(_NoticesViewState) _then) = __$NoticesViewStateCopyWithImpl;
@override @useResult
$Res call({
 List<Notice> notices, NoticeFilter activeFilter, String? expandedNoticeId, Set<String> inFlightNoticeIds, bool isMarkingAllRead, NoticeFeedbackEvent? feedback
});


@override $NoticeFeedbackEventCopyWith<$Res>? get feedback;

}
/// @nodoc
class __$NoticesViewStateCopyWithImpl<$Res>
    implements _$NoticesViewStateCopyWith<$Res> {
  __$NoticesViewStateCopyWithImpl(this._self, this._then);

  final _NoticesViewState _self;
  final $Res Function(_NoticesViewState) _then;

/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? activeFilter = null,Object? expandedNoticeId = freezed,Object? inFlightNoticeIds = null,Object? isMarkingAllRead = null,Object? feedback = freezed,}) {
  return _then(_NoticesViewState(
notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,activeFilter: null == activeFilter ? _self.activeFilter : activeFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedNoticeId: freezed == expandedNoticeId ? _self.expandedNoticeId : expandedNoticeId // ignore: cast_nullable_to_non_nullable
as String?,inFlightNoticeIds: null == inFlightNoticeIds ? _self._inFlightNoticeIds : inFlightNoticeIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackEvent?,
  ));
}

/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $NoticeFeedbackEventCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}
}

// dart format on
