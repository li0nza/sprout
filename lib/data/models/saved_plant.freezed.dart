// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'saved_plant.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SavedPlant {

 int get id; String get commonName; String get scientificName; DateTime get addedAt; List<String> get otherNames; String? get imageUrl; String? get description; String? get watering; List<String> get sunlight; String? get careLevel; String? get cycle; bool get poisonousToPets; Map<String, String> get careSections; int get wateringIntervalDays; int get fertilizingIntervalDays; DateTime? get lastWatered; DateTime? get lastFertilized;
/// Create a copy of SavedPlant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedPlantCopyWith<SavedPlant> get copyWith => _$SavedPlantCopyWithImpl<SavedPlant>(this as SavedPlant, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedPlant&&(identical(other.id, id) || other.id == id)&&(identical(other.commonName, commonName) || other.commonName == commonName)&&(identical(other.scientificName, scientificName) || other.scientificName == scientificName)&&(identical(other.addedAt, addedAt) || other.addedAt == addedAt)&&const DeepCollectionEquality().equals(other.otherNames, otherNames)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.description, description) || other.description == description)&&(identical(other.watering, watering) || other.watering == watering)&&const DeepCollectionEquality().equals(other.sunlight, sunlight)&&(identical(other.careLevel, careLevel) || other.careLevel == careLevel)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.poisonousToPets, poisonousToPets) || other.poisonousToPets == poisonousToPets)&&const DeepCollectionEquality().equals(other.careSections, careSections)&&(identical(other.wateringIntervalDays, wateringIntervalDays) || other.wateringIntervalDays == wateringIntervalDays)&&(identical(other.fertilizingIntervalDays, fertilizingIntervalDays) || other.fertilizingIntervalDays == fertilizingIntervalDays)&&(identical(other.lastWatered, lastWatered) || other.lastWatered == lastWatered)&&(identical(other.lastFertilized, lastFertilized) || other.lastFertilized == lastFertilized));
}


@override
int get hashCode => Object.hash(runtimeType,id,commonName,scientificName,addedAt,const DeepCollectionEquality().hash(otherNames),imageUrl,description,watering,const DeepCollectionEquality().hash(sunlight),careLevel,cycle,poisonousToPets,const DeepCollectionEquality().hash(careSections),wateringIntervalDays,fertilizingIntervalDays,lastWatered,lastFertilized);

@override
String toString() {
  return 'SavedPlant(id: $id, commonName: $commonName, scientificName: $scientificName, addedAt: $addedAt, otherNames: $otherNames, imageUrl: $imageUrl, description: $description, watering: $watering, sunlight: $sunlight, careLevel: $careLevel, cycle: $cycle, poisonousToPets: $poisonousToPets, careSections: $careSections, wateringIntervalDays: $wateringIntervalDays, fertilizingIntervalDays: $fertilizingIntervalDays, lastWatered: $lastWatered, lastFertilized: $lastFertilized)';
}


}

/// @nodoc
abstract mixin class $SavedPlantCopyWith<$Res>  {
  factory $SavedPlantCopyWith(SavedPlant value, $Res Function(SavedPlant) _then) = _$SavedPlantCopyWithImpl;
@useResult
$Res call({
 int id, String commonName, String scientificName, DateTime addedAt, List<String> otherNames, String? imageUrl, String? description, String? watering, List<String> sunlight, String? careLevel, String? cycle, bool poisonousToPets, Map<String, String> careSections, int wateringIntervalDays, int fertilizingIntervalDays, DateTime? lastWatered, DateTime? lastFertilized
});




}
/// @nodoc
class _$SavedPlantCopyWithImpl<$Res>
    implements $SavedPlantCopyWith<$Res> {
  _$SavedPlantCopyWithImpl(this._self, this._then);

  final SavedPlant _self;
  final $Res Function(SavedPlant) _then;

/// Create a copy of SavedPlant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? commonName = null,Object? scientificName = null,Object? addedAt = null,Object? otherNames = null,Object? imageUrl = freezed,Object? description = freezed,Object? watering = freezed,Object? sunlight = null,Object? careLevel = freezed,Object? cycle = freezed,Object? poisonousToPets = null,Object? careSections = null,Object? wateringIntervalDays = null,Object? fertilizingIntervalDays = null,Object? lastWatered = freezed,Object? lastFertilized = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,commonName: null == commonName ? _self.commonName : commonName // ignore: cast_nullable_to_non_nullable
as String,scientificName: null == scientificName ? _self.scientificName : scientificName // ignore: cast_nullable_to_non_nullable
as String,addedAt: null == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as DateTime,otherNames: null == otherNames ? _self.otherNames : otherNames // ignore: cast_nullable_to_non_nullable
as List<String>,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,watering: freezed == watering ? _self.watering : watering // ignore: cast_nullable_to_non_nullable
as String?,sunlight: null == sunlight ? _self.sunlight : sunlight // ignore: cast_nullable_to_non_nullable
as List<String>,careLevel: freezed == careLevel ? _self.careLevel : careLevel // ignore: cast_nullable_to_non_nullable
as String?,cycle: freezed == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as String?,poisonousToPets: null == poisonousToPets ? _self.poisonousToPets : poisonousToPets // ignore: cast_nullable_to_non_nullable
as bool,careSections: null == careSections ? _self.careSections : careSections // ignore: cast_nullable_to_non_nullable
as Map<String, String>,wateringIntervalDays: null == wateringIntervalDays ? _self.wateringIntervalDays : wateringIntervalDays // ignore: cast_nullable_to_non_nullable
as int,fertilizingIntervalDays: null == fertilizingIntervalDays ? _self.fertilizingIntervalDays : fertilizingIntervalDays // ignore: cast_nullable_to_non_nullable
as int,lastWatered: freezed == lastWatered ? _self.lastWatered : lastWatered // ignore: cast_nullable_to_non_nullable
as DateTime?,lastFertilized: freezed == lastFertilized ? _self.lastFertilized : lastFertilized // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [SavedPlant].
extension SavedPlantPatterns on SavedPlant {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SavedPlant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SavedPlant() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SavedPlant value)  $default,){
final _that = this;
switch (_that) {
case _SavedPlant():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SavedPlant value)?  $default,){
final _that = this;
switch (_that) {
case _SavedPlant() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String commonName,  String scientificName,  DateTime addedAt,  List<String> otherNames,  String? imageUrl,  String? description,  String? watering,  List<String> sunlight,  String? careLevel,  String? cycle,  bool poisonousToPets,  Map<String, String> careSections,  int wateringIntervalDays,  int fertilizingIntervalDays,  DateTime? lastWatered,  DateTime? lastFertilized)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SavedPlant() when $default != null:
return $default(_that.id,_that.commonName,_that.scientificName,_that.addedAt,_that.otherNames,_that.imageUrl,_that.description,_that.watering,_that.sunlight,_that.careLevel,_that.cycle,_that.poisonousToPets,_that.careSections,_that.wateringIntervalDays,_that.fertilizingIntervalDays,_that.lastWatered,_that.lastFertilized);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String commonName,  String scientificName,  DateTime addedAt,  List<String> otherNames,  String? imageUrl,  String? description,  String? watering,  List<String> sunlight,  String? careLevel,  String? cycle,  bool poisonousToPets,  Map<String, String> careSections,  int wateringIntervalDays,  int fertilizingIntervalDays,  DateTime? lastWatered,  DateTime? lastFertilized)  $default,) {final _that = this;
switch (_that) {
case _SavedPlant():
return $default(_that.id,_that.commonName,_that.scientificName,_that.addedAt,_that.otherNames,_that.imageUrl,_that.description,_that.watering,_that.sunlight,_that.careLevel,_that.cycle,_that.poisonousToPets,_that.careSections,_that.wateringIntervalDays,_that.fertilizingIntervalDays,_that.lastWatered,_that.lastFertilized);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String commonName,  String scientificName,  DateTime addedAt,  List<String> otherNames,  String? imageUrl,  String? description,  String? watering,  List<String> sunlight,  String? careLevel,  String? cycle,  bool poisonousToPets,  Map<String, String> careSections,  int wateringIntervalDays,  int fertilizingIntervalDays,  DateTime? lastWatered,  DateTime? lastFertilized)?  $default,) {final _that = this;
switch (_that) {
case _SavedPlant() when $default != null:
return $default(_that.id,_that.commonName,_that.scientificName,_that.addedAt,_that.otherNames,_that.imageUrl,_that.description,_that.watering,_that.sunlight,_that.careLevel,_that.cycle,_that.poisonousToPets,_that.careSections,_that.wateringIntervalDays,_that.fertilizingIntervalDays,_that.lastWatered,_that.lastFertilized);case _:
  return null;

}
}

}

/// @nodoc


class _SavedPlant extends SavedPlant {
  const _SavedPlant({required this.id, required this.commonName, required this.scientificName, required this.addedAt, final  List<String> otherNames = const <String>[], this.imageUrl, this.description, this.watering, final  List<String> sunlight = const <String>[], this.careLevel, this.cycle, this.poisonousToPets = false, final  Map<String, String> careSections = const <String, String>{}, this.wateringIntervalDays = 7, this.fertilizingIntervalDays = 14, this.lastWatered, this.lastFertilized}): _otherNames = otherNames,_sunlight = sunlight,_careSections = careSections,super._();
  

@override final  int id;
@override final  String commonName;
@override final  String scientificName;
@override final  DateTime addedAt;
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

@override@JsonKey() final  int wateringIntervalDays;
@override@JsonKey() final  int fertilizingIntervalDays;
@override final  DateTime? lastWatered;
@override final  DateTime? lastFertilized;

/// Create a copy of SavedPlant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavedPlantCopyWith<_SavedPlant> get copyWith => __$SavedPlantCopyWithImpl<_SavedPlant>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavedPlant&&(identical(other.id, id) || other.id == id)&&(identical(other.commonName, commonName) || other.commonName == commonName)&&(identical(other.scientificName, scientificName) || other.scientificName == scientificName)&&(identical(other.addedAt, addedAt) || other.addedAt == addedAt)&&const DeepCollectionEquality().equals(other._otherNames, _otherNames)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.description, description) || other.description == description)&&(identical(other.watering, watering) || other.watering == watering)&&const DeepCollectionEquality().equals(other._sunlight, _sunlight)&&(identical(other.careLevel, careLevel) || other.careLevel == careLevel)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.poisonousToPets, poisonousToPets) || other.poisonousToPets == poisonousToPets)&&const DeepCollectionEquality().equals(other._careSections, _careSections)&&(identical(other.wateringIntervalDays, wateringIntervalDays) || other.wateringIntervalDays == wateringIntervalDays)&&(identical(other.fertilizingIntervalDays, fertilizingIntervalDays) || other.fertilizingIntervalDays == fertilizingIntervalDays)&&(identical(other.lastWatered, lastWatered) || other.lastWatered == lastWatered)&&(identical(other.lastFertilized, lastFertilized) || other.lastFertilized == lastFertilized));
}


@override
int get hashCode => Object.hash(runtimeType,id,commonName,scientificName,addedAt,const DeepCollectionEquality().hash(_otherNames),imageUrl,description,watering,const DeepCollectionEquality().hash(_sunlight),careLevel,cycle,poisonousToPets,const DeepCollectionEquality().hash(_careSections),wateringIntervalDays,fertilizingIntervalDays,lastWatered,lastFertilized);

@override
String toString() {
  return 'SavedPlant(id: $id, commonName: $commonName, scientificName: $scientificName, addedAt: $addedAt, otherNames: $otherNames, imageUrl: $imageUrl, description: $description, watering: $watering, sunlight: $sunlight, careLevel: $careLevel, cycle: $cycle, poisonousToPets: $poisonousToPets, careSections: $careSections, wateringIntervalDays: $wateringIntervalDays, fertilizingIntervalDays: $fertilizingIntervalDays, lastWatered: $lastWatered, lastFertilized: $lastFertilized)';
}


}

/// @nodoc
abstract mixin class _$SavedPlantCopyWith<$Res> implements $SavedPlantCopyWith<$Res> {
  factory _$SavedPlantCopyWith(_SavedPlant value, $Res Function(_SavedPlant) _then) = __$SavedPlantCopyWithImpl;
@override @useResult
$Res call({
 int id, String commonName, String scientificName, DateTime addedAt, List<String> otherNames, String? imageUrl, String? description, String? watering, List<String> sunlight, String? careLevel, String? cycle, bool poisonousToPets, Map<String, String> careSections, int wateringIntervalDays, int fertilizingIntervalDays, DateTime? lastWatered, DateTime? lastFertilized
});




}
/// @nodoc
class __$SavedPlantCopyWithImpl<$Res>
    implements _$SavedPlantCopyWith<$Res> {
  __$SavedPlantCopyWithImpl(this._self, this._then);

  final _SavedPlant _self;
  final $Res Function(_SavedPlant) _then;

/// Create a copy of SavedPlant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? commonName = null,Object? scientificName = null,Object? addedAt = null,Object? otherNames = null,Object? imageUrl = freezed,Object? description = freezed,Object? watering = freezed,Object? sunlight = null,Object? careLevel = freezed,Object? cycle = freezed,Object? poisonousToPets = null,Object? careSections = null,Object? wateringIntervalDays = null,Object? fertilizingIntervalDays = null,Object? lastWatered = freezed,Object? lastFertilized = freezed,}) {
  return _then(_SavedPlant(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,commonName: null == commonName ? _self.commonName : commonName // ignore: cast_nullable_to_non_nullable
as String,scientificName: null == scientificName ? _self.scientificName : scientificName // ignore: cast_nullable_to_non_nullable
as String,addedAt: null == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as DateTime,otherNames: null == otherNames ? _self._otherNames : otherNames // ignore: cast_nullable_to_non_nullable
as List<String>,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,watering: freezed == watering ? _self.watering : watering // ignore: cast_nullable_to_non_nullable
as String?,sunlight: null == sunlight ? _self._sunlight : sunlight // ignore: cast_nullable_to_non_nullable
as List<String>,careLevel: freezed == careLevel ? _self.careLevel : careLevel // ignore: cast_nullable_to_non_nullable
as String?,cycle: freezed == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as String?,poisonousToPets: null == poisonousToPets ? _self.poisonousToPets : poisonousToPets // ignore: cast_nullable_to_non_nullable
as bool,careSections: null == careSections ? _self._careSections : careSections // ignore: cast_nullable_to_non_nullable
as Map<String, String>,wateringIntervalDays: null == wateringIntervalDays ? _self.wateringIntervalDays : wateringIntervalDays // ignore: cast_nullable_to_non_nullable
as int,fertilizingIntervalDays: null == fertilizingIntervalDays ? _self.fertilizingIntervalDays : fertilizingIntervalDays // ignore: cast_nullable_to_non_nullable
as int,lastWatered: freezed == lastWatered ? _self.lastWatered : lastWatered // ignore: cast_nullable_to_non_nullable
as DateTime?,lastFertilized: freezed == lastFertilized ? _self.lastFertilized : lastFertilized // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
