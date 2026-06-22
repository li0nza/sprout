// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_adapters.dart';

// **************************************************************************
// AdaptersGenerator
// **************************************************************************

class SavedPlantAdapter extends TypeAdapter<SavedPlant> {
  @override
  final typeId = 0;

  @override
  SavedPlant read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SavedPlant(
      id: (fields[0] as num).toInt(),
      commonName: fields[1] as String,
      scientificName: fields[2] as String,
      addedAt: fields[3] as DateTime,
      otherNames: fields[4] == null ? [] : (fields[4] as List).cast<String>(),
      imageUrl: fields[5] as String?,
      description: fields[6] as String?,
      watering: fields[7] as String?,
      sunlight: fields[8] == null ? [] : (fields[8] as List).cast<String>(),
      careLevel: fields[9] as String?,
      cycle: fields[10] as String?,
      poisonousToPets: fields[11] == null ? false : fields[11] as bool,
      careSections: fields[12] == null
          ? {}
          : (fields[12] as Map).cast<String, String>(),
      wateringIntervalDays: fields[15] == null
          ? 7
          : (fields[15] as num).toInt(),
      fertilizingIntervalDays: fields[16] == null
          ? 14
          : (fields[16] as num).toInt(),
      lastWatered: fields[13] as DateTime?,
      lastFertilized: fields[14] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, SavedPlant obj) {
    writer
      ..writeByte(17)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.commonName)
      ..writeByte(2)
      ..write(obj.scientificName)
      ..writeByte(3)
      ..write(obj.addedAt)
      ..writeByte(4)
      ..write(obj.otherNames)
      ..writeByte(5)
      ..write(obj.imageUrl)
      ..writeByte(6)
      ..write(obj.description)
      ..writeByte(7)
      ..write(obj.watering)
      ..writeByte(8)
      ..write(obj.sunlight)
      ..writeByte(9)
      ..write(obj.careLevel)
      ..writeByte(10)
      ..write(obj.cycle)
      ..writeByte(11)
      ..write(obj.poisonousToPets)
      ..writeByte(12)
      ..write(obj.careSections)
      ..writeByte(13)
      ..write(obj.lastWatered)
      ..writeByte(14)
      ..write(obj.lastFertilized)
      ..writeByte(15)
      ..write(obj.wateringIntervalDays)
      ..writeByte(16)
      ..write(obj.fertilizingIntervalDays);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SavedPlantAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
