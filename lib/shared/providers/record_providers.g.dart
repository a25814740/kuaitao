// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$recordNotifierHash() => r'c91b4a321bda9d728eba4089e6d59fe87b7b4283';

/// See also [RecordNotifier].
@ProviderFor(RecordNotifier)
final recordNotifierProvider = AutoDisposeAsyncNotifierProvider<RecordNotifier,
    List<EscapeRecord>>.internal(
  RecordNotifier.new,
  name: r'recordNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$recordNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$RecordNotifier = AutoDisposeAsyncNotifier<List<EscapeRecord>>;
String _$targetTimeNotifierHash() =>
    r'a62db7886a7fd06254aa5c8da65851d0d1c647d3';

/// See also [TargetTimeNotifier].
@ProviderFor(TargetTimeNotifier)
final targetTimeNotifierProvider =
    AutoDisposeNotifierProvider<TargetTimeNotifier, DateTime>.internal(
  TargetTimeNotifier.new,
  name: r'targetTimeNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$targetTimeNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$TargetTimeNotifier = AutoDisposeNotifier<DateTime>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
