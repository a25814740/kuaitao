// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'escape_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

EscapeRecord _$EscapeRecordFromJson(Map<String, dynamic> json) {
  return _EscapeRecord.fromJson(json);
}

/// @nodoc
mixin _$EscapeRecord {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  DateTime get actualTime => throw _privateConstructorUsedError;
  DateTime get targetTime => throw _privateConstructorUsedError;
  Duration get diff => throw _privateConstructorUsedError;
  String get status =>
      throw _privateConstructorUsedError; // 'on-time', 'late', 'early'
  int get score => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;

  /// Serializes this EscapeRecord to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EscapeRecord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EscapeRecordCopyWith<EscapeRecord> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EscapeRecordCopyWith<$Res> {
  factory $EscapeRecordCopyWith(
          EscapeRecord value, $Res Function(EscapeRecord) then) =
      _$EscapeRecordCopyWithImpl<$Res, EscapeRecord>;
  @useResult
  $Res call(
      {String id,
      String userId,
      DateTime actualTime,
      DateTime targetTime,
      Duration diff,
      String status,
      int score,
      String? note});
}

/// @nodoc
class _$EscapeRecordCopyWithImpl<$Res, $Val extends EscapeRecord>
    implements $EscapeRecordCopyWith<$Res> {
  _$EscapeRecordCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EscapeRecord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? actualTime = null,
    Object? targetTime = null,
    Object? diff = null,
    Object? status = null,
    Object? score = null,
    Object? note = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      actualTime: null == actualTime
          ? _value.actualTime
          : actualTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      targetTime: null == targetTime
          ? _value.targetTime
          : targetTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      diff: null == diff
          ? _value.diff
          : diff // ignore: cast_nullable_to_non_nullable
              as Duration,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      score: null == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as int,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EscapeRecordImplCopyWith<$Res>
    implements $EscapeRecordCopyWith<$Res> {
  factory _$$EscapeRecordImplCopyWith(
          _$EscapeRecordImpl value, $Res Function(_$EscapeRecordImpl) then) =
      __$$EscapeRecordImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      DateTime actualTime,
      DateTime targetTime,
      Duration diff,
      String status,
      int score,
      String? note});
}

/// @nodoc
class __$$EscapeRecordImplCopyWithImpl<$Res>
    extends _$EscapeRecordCopyWithImpl<$Res, _$EscapeRecordImpl>
    implements _$$EscapeRecordImplCopyWith<$Res> {
  __$$EscapeRecordImplCopyWithImpl(
      _$EscapeRecordImpl _value, $Res Function(_$EscapeRecordImpl) _then)
      : super(_value, _then);

  /// Create a copy of EscapeRecord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? actualTime = null,
    Object? targetTime = null,
    Object? diff = null,
    Object? status = null,
    Object? score = null,
    Object? note = freezed,
  }) {
    return _then(_$EscapeRecordImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      actualTime: null == actualTime
          ? _value.actualTime
          : actualTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      targetTime: null == targetTime
          ? _value.targetTime
          : targetTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      diff: null == diff
          ? _value.diff
          : diff // ignore: cast_nullable_to_non_nullable
              as Duration,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      score: null == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as int,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EscapeRecordImpl implements _EscapeRecord {
  const _$EscapeRecordImpl(
      {required this.id,
      required this.userId,
      required this.actualTime,
      required this.targetTime,
      required this.diff,
      required this.status,
      required this.score,
      this.note});

  factory _$EscapeRecordImpl.fromJson(Map<String, dynamic> json) =>
      _$$EscapeRecordImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final DateTime actualTime;
  @override
  final DateTime targetTime;
  @override
  final Duration diff;
  @override
  final String status;
// 'on-time', 'late', 'early'
  @override
  final int score;
  @override
  final String? note;

  @override
  String toString() {
    return 'EscapeRecord(id: $id, userId: $userId, actualTime: $actualTime, targetTime: $targetTime, diff: $diff, status: $status, score: $score, note: $note)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EscapeRecordImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.actualTime, actualTime) ||
                other.actualTime == actualTime) &&
            (identical(other.targetTime, targetTime) ||
                other.targetTime == targetTime) &&
            (identical(other.diff, diff) || other.diff == diff) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, userId, actualTime,
      targetTime, diff, status, score, note);

  /// Create a copy of EscapeRecord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EscapeRecordImplCopyWith<_$EscapeRecordImpl> get copyWith =>
      __$$EscapeRecordImplCopyWithImpl<_$EscapeRecordImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EscapeRecordImplToJson(
      this,
    );
  }
}

abstract class _EscapeRecord implements EscapeRecord {
  const factory _EscapeRecord(
      {required final String id,
      required final String userId,
      required final DateTime actualTime,
      required final DateTime targetTime,
      required final Duration diff,
      required final String status,
      required final int score,
      final String? note}) = _$EscapeRecordImpl;

  factory _EscapeRecord.fromJson(Map<String, dynamic> json) =
      _$EscapeRecordImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  DateTime get actualTime;
  @override
  DateTime get targetTime;
  @override
  Duration get diff;
  @override
  String get status; // 'on-time', 'late', 'early'
  @override
  int get score;
  @override
  String? get note;

  /// Create a copy of EscapeRecord
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EscapeRecordImplCopyWith<_$EscapeRecordImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
