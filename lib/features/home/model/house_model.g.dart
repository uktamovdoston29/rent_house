// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'house_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HouseModelAdapter extends TypeAdapter<HouseModel> {
  @override
  final int typeId = 0;

  @override
  HouseModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HouseModel(
      id: fields[1] as String,
      image: fields[2] as String,
      latitude: fields[3] as double?,
      longitude: fields[4] as double?,
      locationName: fields[5] as String,
      name: fields[6] as String,
      price: fields[7] as int,
      rating: fields[8] as double,
      rooms: fields[9] == null ? 0 : fields[9] as int,
      ownerPhone: fields[10] == null ? '' : fields[10] as String,
      audience: fields[11] == null ? [] : (fields[11] as List).cast<String>(),
      amenities: fields[12] == null ? [] : (fields[12] as List).cast<String>(),
      images: fields[13] == null ? [] : (fields[13] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, HouseModel obj) {
    writer
      ..writeByte(13)
      ..writeByte(1)
      ..write(obj.id)
      ..writeByte(2)
      ..write(obj.image)
      ..writeByte(3)
      ..write(obj.latitude)
      ..writeByte(4)
      ..write(obj.longitude)
      ..writeByte(5)
      ..write(obj.locationName)
      ..writeByte(6)
      ..write(obj.name)
      ..writeByte(7)
      ..write(obj.price)
      ..writeByte(8)
      ..write(obj.rating)
      ..writeByte(9)
      ..write(obj.rooms)
      ..writeByte(10)
      ..write(obj.ownerPhone)
      ..writeByte(11)
      ..write(obj.audience)
      ..writeByte(12)
      ..write(obj.amenities)
      ..writeByte(13)
      ..write(obj.images);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HouseModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
