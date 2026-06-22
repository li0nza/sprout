// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scan_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ScanState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScanState()';
}


}

/// @nodoc
class $ScanStateCopyWith<$Res>  {
$ScanStateCopyWith(ScanState _, $Res Function(ScanState) __);
}


/// Adds pattern-matching-related methods to [ScanState].
extension ScanStatePatterns on ScanState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ScanInitial value)?  initial,TResult Function( ScanLoading value)?  loading,TResult Function( ScanLoaded value)?  loaded,TResult Function( ScanError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ScanInitial() when initial != null:
return initial(_that);case ScanLoading() when loading != null:
return loading(_that);case ScanLoaded() when loaded != null:
return loaded(_that);case ScanError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ScanInitial value)  initial,required TResult Function( ScanLoading value)  loading,required TResult Function( ScanLoaded value)  loaded,required TResult Function( ScanError value)  error,}){
final _that = this;
switch (_that) {
case ScanInitial():
return initial(_that);case ScanLoading():
return loading(_that);case ScanLoaded():
return loaded(_that);case ScanError():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ScanInitial value)?  initial,TResult? Function( ScanLoading value)?  loading,TResult? Function( ScanLoaded value)?  loaded,TResult? Function( ScanError value)?  error,}){
final _that = this;
switch (_that) {
case ScanInitial() when initial != null:
return initial(_that);case ScanLoading() when loading != null:
return loading(_that);case ScanLoaded() when loaded != null:
return loaded(_that);case ScanError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( Plant plant,  bool alreadySaved)?  loaded,TResult Function( PlantApiError error,  String query)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ScanInitial() when initial != null:
return initial();case ScanLoading() when loading != null:
return loading();case ScanLoaded() when loaded != null:
return loaded(_that.plant,_that.alreadySaved);case ScanError() when error != null:
return error(_that.error,_that.query);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( Plant plant,  bool alreadySaved)  loaded,required TResult Function( PlantApiError error,  String query)  error,}) {final _that = this;
switch (_that) {
case ScanInitial():
return initial();case ScanLoading():
return loading();case ScanLoaded():
return loaded(_that.plant,_that.alreadySaved);case ScanError():
return error(_that.error,_that.query);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( Plant plant,  bool alreadySaved)?  loaded,TResult? Function( PlantApiError error,  String query)?  error,}) {final _that = this;
switch (_that) {
case ScanInitial() when initial != null:
return initial();case ScanLoading() when loading != null:
return loading();case ScanLoaded() when loaded != null:
return loaded(_that.plant,_that.alreadySaved);case ScanError() when error != null:
return error(_that.error,_that.query);case _:
  return null;

}
}

}

/// @nodoc


class ScanInitial implements ScanState {
  const ScanInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScanState.initial()';
}


}




/// @nodoc


class ScanLoading implements ScanState {
  const ScanLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScanState.loading()';
}


}




/// @nodoc


class ScanLoaded implements ScanState {
  const ScanLoaded(this.plant, {required this.alreadySaved});
  

 final  Plant plant;
 final  bool alreadySaved;

/// Create a copy of ScanState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScanLoadedCopyWith<ScanLoaded> get copyWith => _$ScanLoadedCopyWithImpl<ScanLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanLoaded&&(identical(other.plant, plant) || other.plant == plant)&&(identical(other.alreadySaved, alreadySaved) || other.alreadySaved == alreadySaved));
}


@override
int get hashCode => Object.hash(runtimeType,plant,alreadySaved);

@override
String toString() {
  return 'ScanState.loaded(plant: $plant, alreadySaved: $alreadySaved)';
}


}

/// @nodoc
abstract mixin class $ScanLoadedCopyWith<$Res> implements $ScanStateCopyWith<$Res> {
  factory $ScanLoadedCopyWith(ScanLoaded value, $Res Function(ScanLoaded) _then) = _$ScanLoadedCopyWithImpl;
@useResult
$Res call({
 Plant plant, bool alreadySaved
});


$PlantCopyWith<$Res> get plant;

}
/// @nodoc
class _$ScanLoadedCopyWithImpl<$Res>
    implements $ScanLoadedCopyWith<$Res> {
  _$ScanLoadedCopyWithImpl(this._self, this._then);

  final ScanLoaded _self;
  final $Res Function(ScanLoaded) _then;

/// Create a copy of ScanState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? plant = null,Object? alreadySaved = null,}) {
  return _then(ScanLoaded(
null == plant ? _self.plant : plant // ignore: cast_nullable_to_non_nullable
as Plant,alreadySaved: null == alreadySaved ? _self.alreadySaved : alreadySaved // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ScanState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlantCopyWith<$Res> get plant {
  
  return $PlantCopyWith<$Res>(_self.plant, (value) {
    return _then(_self.copyWith(plant: value));
  });
}
}

/// @nodoc


class ScanError implements ScanState {
  const ScanError(this.error, this.query);
  

 final  PlantApiError error;
 final  String query;

/// Create a copy of ScanState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScanErrorCopyWith<ScanError> get copyWith => _$ScanErrorCopyWithImpl<ScanError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanError&&(identical(other.error, error) || other.error == error)&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,error,query);

@override
String toString() {
  return 'ScanState.error(error: $error, query: $query)';
}


}

/// @nodoc
abstract mixin class $ScanErrorCopyWith<$Res> implements $ScanStateCopyWith<$Res> {
  factory $ScanErrorCopyWith(ScanError value, $Res Function(ScanError) _then) = _$ScanErrorCopyWithImpl;
@useResult
$Res call({
 PlantApiError error, String query
});




}
/// @nodoc
class _$ScanErrorCopyWithImpl<$Res>
    implements $ScanErrorCopyWith<$Res> {
  _$ScanErrorCopyWithImpl(this._self, this._then);

  final ScanError _self;
  final $Res Function(ScanError) _then;

/// Create a copy of ScanState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,Object? query = null,}) {
  return _then(ScanError(
null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as PlantApiError,null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
