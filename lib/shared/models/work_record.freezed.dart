// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'work_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WorkRecord _$WorkRecordFromJson(Map<String, dynamic> json) {
  return _WorkRecord.fromJson(json);
}

/// @nodoc
mixin _$WorkRecord {
  String get id => throw _privateConstructorUsedError;
  DateTime get actualTime => throw _privateConstructorUsedError;
  DateTime get targetTime => throw _privateConstructorUsedError;
  OffDutyStatus get status => throw _privateConstructorUsedError;
  int get diffInMinutes => throw _privateConstructorUsedError;
  String? get mood => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;

  /// Serializes this WorkRecord to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkRecord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkRecordCopyWith<WorkRecord> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkRecordCopyWith<$Res> {
  factory $WorkRecordCopyWith(
          WorkRecord value, $Res Function(WorkRecord) then) =
      _$WorkRecordCopyWithImpl<$Res, WorkRecord>;
  @useResult
  $Res call(
      {String id,
      DateTime actualTime,
      DateTime targetTime,
      OffDutyStatus status,
      int diffInMinutes,
      String? mood,
      String? note});
}

/// @nodoc
class _$WorkRecordCopyWithImpl<$Res, $Val extends WorkRecord>
    implements $WorkRecordCopyWith<$Res> {
  _$WorkRecordCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkRecord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? actualTime = null,
    Object? targetTime = null,
    Object? status = null,
    Object? diffInMinutes = null,
    Object? mood = freezed,
    Object? note = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      actualTime: null == actualTime
          ? _value.actualTime
          : actualTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      targetTime: null == targetTime
          ? _value.targetTime
          : targetTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as OffDutyStatus,
      diffInMinutes: null == diffInMinutes
          ? _value.diffInMinutes
          : diffInMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      mood: freezed == mood
          ? _value.mood
          : mood // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WorkRecordImplCopyWith<$Res>
    implements $WorkRecordCopyWith<$Res> {
  factory _$$WorkRecordImplCopyWith(
          _$WorkRecordImpl value, $Res Function(_$WorkRecordImpl) then) =
      __$$WorkRecordImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      DateTime actualTime,
      DateTime targetTime,
      OffDutyStatus status,
      int diffInMinutes,
      String? mood,
      String? note});
}

/// @nodoc
class __$$WorkRecordImplCopyWithImpl<$Res>
    extends _$WorkRecordCopyWithImpl<$Res, _$WorkRecordImpl>
    implements _$$WorkRecordImplCopyWith<$Res> {
  __$$WorkRecordImplCopyWithImpl(
      _$WorkRecordImpl _value, $Res Function(_$WorkRecordImpl) _then)
      : super(_value, _then);

  /// Create a copy of WorkRecord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? actualTime = null,
    Object? targetTime = null,
    Object? status = null,
    Object? diffInMinutes = null,
    Object? mood = freezed,
    Object? note = freezed,
  }) {
    return _then(_$WorkRecordImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      actualTime: null == actualTime
          ? _value.actualTime
          : actualTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      targetTime: null == targetTime
          ? _value.targetTime
          : targetTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as OffDutyStatus,
      diffInMinutes: null == diffInMinutes
          ? _value.diffInMinutes
          : diffInMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      mood: freezed == mood
          ? _value.mood
          : mood // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkRecordImpl implements _WorkRecord {
  const _$WorkRecordImpl(
      {required this.id,
      required this.actualTime,
      required this.targetTime,
      required this.status,
      required this.diffInMinutes,
      this.mood,
      this.note});

  factory _$WorkRecordImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkRecordImplFromJson(json);

  @override
  final String id;
  @override
  final DateTime actualTime;
  @override
  final DateTime targetTime;
  @override
  final OffDutyStatus status;
  @override
  final int diffInMinutes;
  @override
  final String? mood;
  @override
  final String? note;

  @override
  String toString() {
    return 'WorkRecord(id: $id, actualTime: $actualTime, targetTime: $targetTime, status: $status, diffInMinutes: $diffInMinutes, mood: $mood, note: $note)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkRecordImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.actualTime, actualTime) ||
                other.actualTime == actualTime) &&
            (identical(other.targetTime, targetTime) ||
                other.targetTime == targetTime) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.diffInMinutes, diffInMinutes) ||
                other.diffInMinutes == diffInMinutes) &&
            (identical(other.mood, mood) || other.mood == mood) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, actualTime, targetTime,
      status, diffInMinutes, mood, note);

  /// Create a copy of WorkRecord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkRecordImplCopyWith<_$WorkRecordImpl> get copyWith =>
      __$$WorkRecordImplCopyWithImpl<_$WorkRecordImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkRecordImplToJson(
      this,
    );
  }
}

abstract class _WorkRecord implements WorkRecord {
  const factory _WorkRecord(
      {required final String id,
      required final DateTime actualTime,
      required final DateTime targetTime,
      required final OffDutyStatus status,
      required final int diffInMinutes,
      final String? mood,
      final String? note}) = _$WorkRecordImpl;

  factory _WorkRecord.fromJson(Map<String, dynamic> json) =
      _$WorkRecordImpl.fromJson;

  @override
  String get id;
  @override
  DateTime get actualTime;
  @override
  DateTime get targetTime;
  @override
  OffDutyStatus get status;
  @override
  int get diffInMinutes;
  @override
  String? get mood;
  @override
  String? get note;

  /// Create a copy of WorkRecord
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkRecordImplCopyWith<_$WorkRecordImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
