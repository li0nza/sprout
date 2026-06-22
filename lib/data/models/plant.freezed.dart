// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plant.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Plant {

 int get id; String get commonName; String get scientificName; List<String> get otherNames; String? get imageUrl; String? get description; String? get watering; List<String> get sunlight; String? get careLevel; String? get cycle; bool get poisonousToPets; Map<String, String> get careSections;
/// Create a copy of Plant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlantCopyWith<Plant> get copyWith => _$PlantCopyWithImpl<Plant>(this as Plant, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Plant&&(identical(other.id, id) || other.id == id)&&(identical(other.commonName, commonName) || other.commonName == commonName)&&(identical(other.scientificName, scientificName) || other.scientificName == scientificName)&&const DeepCollectionEquality().equals(other.otherNames, otherNames)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.description, description) || other.description == description)&&(identical(other.watering, watering) || other.watering == watering)&&const DeepCollectionEquality().equals(other.sunlight, sunlight)&&(identical(other.careLevel, careLevel) || other.careLevel == careLevel)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.poisonousToPets, poisonousToPets) || other.poisonousToPets == poisonousToPets)&&const DeepCollectionEquality().equals(other.careSections, careSections));
}


@override
int get hashCode => Object.hash(runtimeType,id,commonName,scientificName,const DeepCollectionEquality().hash(otherNames),imageUrl,description,watering,const DeepCollectionEquality().hash(sunlight),careLevel,cycle,poisonousToPets,const DeepCollectionEquality().hash(careSections));

@override
String toString() {
  return 'Plant(id: $id, commonName: $commonName, scientificName: $scientificName, otherNames: $otherNames, imageUrl: $imageUrl, description: $description, watering: $watering, sunlight: $sunlight, careLevel: $careLevel, cycle: $cycle, poisonousToPets: $poisonousToPets, careSections: $careSections)';
}


}

/// @nodoc
abstract mixin class $PlantCopyWith<$Res>  {
  factory $PlantCopyWith(Plant value, $Res Function(Plant) _then) = _$PlantCopyWithImpl;
@useResult
$Res call({
 int id, String commonName, String scientificName, List<String> otherNames, String? imageUrl, String? description, String? watering, List<String> sunlight, String? careLevel, String? cycle, bool poisonousToPets, Map<String, String> careSections
});




}
/// @nodoc
class _$PlantCopyWithImpl<$Res>
    implements $PlantCopyWith<$Res> {
  _$PlantCopyWithImpl(this._self, this._then);

  final Plant _self;
  final $Res Function(Plant) _then;

/// Create a copy of Plant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? commonName = null,Object? scientificName = null,Object? otherNames = null,Object? imageUrl = freezed,Object? description = freezed,Object? watering = freezed,Object? sunlight = null,Object? careLevel = freezed,Object? cycle = freezed,Object? poisonousToPets = null,Object? careSections = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,commonName: null == commonName ? _self.commonName : commonName // ignore: cast_nullable_to_non_nullable
as String,scientificName: null == scientificName ? _self.scientificName : scientificName // ignore: cast_nullable_to_non_nullable
as String,otherNames: null == otherNames ? _self.otherNames : otherNames // ignore: cast_nullable_to_non_nullable
as List<String>,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,watering: freezed == watering ? _self.watering : watering // ignore: cast_nullable_to_non_nullable
as String?,sunlight: null == sunlight ? _self.sunlight : sunlight // ignore: cast_nullable_to_non_nullable
as List<String>,careLevel: freezed == careLevel ? _self.careLevel : careLevel // ignore: cast_nullable_to_non_nullable
as String?,cycle: freezed == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as String?,poisonousToPets: null == poisonousToPets ? _self.poisonousToPets : poisonousToPets // ignore: cast_nullable_to_non_nullable
as bool,careSections: null == careSections ? _self.careSections : careSections // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [Plant].
extension PlantPatterns on Plant {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Plant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Plant() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Plant value)  $default,){
final _that = this;
switch (_that) {
case _Plant():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Plant value)?  $default,){
final _that = this;
switch (_that) {
case _Plant() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String commonName,  String scientificName,  List<String> otherNames,  String? imageUrl,  String? description,  String? watering,  List<String> sunlight,  String? careLevel,  String? cycle,  bool poisonousToPets,  Map<String, String> careSections)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Plant() when $default != null:
return $default(_that.id,_that.commonName,_that.scientificName,_that.otherNames,_that.imageUrl,_that.description,_that.watering,_that.sunlight,_that.careLevel,_that.cycle,_that.poisonousToPets,_that.careSections);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String commonName,  String scientificName,  List<String> otherNames,  String? imageUrl,  String? description,  String? watering,  List<String> sunlight,  String? careLevel,  String? cycle,  bool poisonousToPets,  Map<String, String> careSections)  $default,) {final _that = this;
switch (_that) {
case _Plant():
return $default(_that.id,_that.commonName,_that.scientificName,_that.otherNames,_that.imageUrl,_that.description,_that.watering,_that.sunlight,_that.careLevel,_that.cycle,_that.poisonousToPets,_that.careSections);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String commonName,  String scientificName,  List<String> otherNames,  String? imageUrl,  String? description,  String? watering,  List<String> sunlight,  String? careLevel,  String? cycle,  bool poisonousToPets,  Map<String, String> careSections)?  $default,) {final _that = this;
switch (_that) {
case _Plant() when $default != null:
return $default(_that.id,_that.commonName,_that.scientificName,_that.otherNames,_that.imageUrl,_that.description,_that.watering,_that.sunlight,_that.careLevel,_that.cycle,_that.poisonousToPets,_that.careSections);case _:
  return null;

}
}

}

/// @nodoc


class _Plant extends Plant {
  const _Plant({required this.id, required this.commonName, required this.scientificName, final  List<String> otherNames = const <String>[], this.imageUrl, this.description, this.watering, final  List<String> sunlight = const <String>[], this.careLevel, this.cycle, this.poisonousToPets = false, final  Map<String, String> careSections = const <String, String>{}}): _otherNames = otherNames,_sunlight = sunlight,_careSections = careSections,super._();
  

@override final  int id;
@override final  String commonName;
@override final  String scientificName;
 final  List<String> _otherNames;
@override@JsonKey() List<String> get otherNames {
  if (_otherNames is EqualUnmodifiableListView) return _otherNames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_otherNames);
}

@override final  String? imageUrl;
@override final  String? description;
@override final  String? watering;
 final  List<String> _sunlight;
@override@JsonKey() List<String> get sunlight {
  if (_sunlight is EqualUnmodifiableListView) return _sunlight;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sunlight);
}

@override final  String? careLevel;
@override final  String? cycle;
@override@JsonKey() final  bool poisonousToPets;
 final  Map<String, String> _careSections;
@override@JsonKey() Map<String, String> get careSections {
  if (_careSections is EqualUnmodifiableMapView) return _careSections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_careSections);
}


/// Create a copy of Plant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlantCopyWith<_Plant> get copyWith => __$PlantCopyWithImpl<_Plant>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Plant&&(identical(other.id, id) || other.id == id)&&(identical(other.commonName, commonName) || other.commonName == commonName)&&(identical(other.scientificName, scientificName) || other.scientificName == scientificName)&&const DeepCollectionEquality().equals(other._otherNames, _otherNames)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.description, description) || other.description == description)&&(identical(other.watering, watering) || other.watering == watering)&&const DeepCollectionEquality().equals(other._sunlight, _sunlight)&&(identical(other.careLevel, careLevel) || other.careLevel == careLevel)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.poisonousToPets, poisonousToPets) || other.poisonousToPets == poisonousToPets)&&const DeepCollectionEquality().equals(other._careSections, _careSections));
}


@override
int get hashCode => Object.hash(runtimeType,id,commonName,scientificName,const DeepCollectionEquality().hash(_otherNames),imageUrl,description,watering,const DeepCollectionEquality().hash(_sunlight),careLevel,cycle,poisonousToPets,const DeepCollectionEquality().hash(_careSections));

@override
String toString() {
  return 'Plant(id: $id, commonName: $commonName, scientificName: $scientificName, otherNames: $otherNames, imageUrl: $imageUrl, description: $description, watering: $watering, sunlight: $sunlight, careLevel: $careLevel, cycle: $cycle, poisonousToPets: $poisonousToPets, careSections: $careSections)';
}


}

/// @nodoc
abstract mixin class _$PlantCopyWith<$Res> implements $PlantCopyWith<$Res> {
  factory _$PlantCopyWith(_Plant value, $Res Function(_Plant) _then) = __$PlantCopyWithImpl;
@override @useResult
$Res call({
 int id, String commonName, String scientificName, List<String> otherNames, String? imageUrl, String? description, String? watering, List<String> sunlight, String? careLevel, String? cycle, bool poisonousToPets, Map<String, String> careSections
});




}
/// @nodoc
class __$PlantCopyWithImpl<$Res>
    implements _$PlantCopyWith<$Res> {
  __$PlantCopyWithImpl(this._self, this._then);

  final _Plant _self;
  final $Res Function(_Plant) _then;

/// Create a copy of Plant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? commonName = null,Object? scientificName = null,Object? otherNames = null,Object? imageUrl = freezed,Object? description = freezed,Object? watering = freezed,Object? sunlight = null,Object? careLevel = freezed,Object? cycle = freezed,Object? poisonousToPets = null,Object? careSections = null,}) {
  return _then(_Plant(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,commonName: null == commonName ? _self.commonName : commonName // ignore: cast_nullable_to_non_nullable
as String,scientificName: null == scientificName ? _self.scientificName : scientificName // ignore: cast_nullable_to_non_nullable
as String,otherNames: null == otherNames ? _self._otherNames : otherNames // ignore: cast_nullable_to_non_nullable
as List<String>,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,watering: freezed == watering ? _self.watering : watering // ignore: cast_nullable_to_non_nullable
as String?,sunlight: null == sunlight ? _self._sunlight : sunlight // ignore: cast_nullable_to_non_nullable
as List<String>,careLevel: freezed == careLevel ? _self.careLevel : careLevel // ignore: cast_nullable_to_non_nullable
as String?,cycle: freezed == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as String?,poisonousToPets: null == poisonousToPets ? _self.poisonousToPets : poisonousToPets // ignore: cast_nullable_to_non_nullable
as bool,careSections: null == careSections ? _self._careSections : careSections // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

// dart format on
