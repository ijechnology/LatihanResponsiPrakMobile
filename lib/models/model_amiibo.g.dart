// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_amiibo.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AmiiboAdapter extends TypeAdapter<Amiibo> {
  @override
  final int typeId = 0;

  @override
  Amiibo read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Amiibo(
      amiiboSeries: fields[0] as String,
      character: fields[1] as String,
      gameSeries: fields[2] as String,
      image: fields[3] as String,
      name: fields[4] as String,
      type: fields[5] as String,
      head: fields[6] as String,
      tail: fields[7] as String,
      auRelease: fields[8] as String?,
      euRelease: fields[9] as String?,
      jpRelease: fields[10] as String?,
      naRelease: fields[11] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Amiibo obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.amiiboSeries)
      ..writeByte(1)
      ..write(obj.character)
      ..writeByte(2)
      ..write(obj.gameSeries)
      ..writeByte(3)
      ..write(obj.image)
      ..writeByte(4)
      ..write(obj.name)
      ..writeByte(5)
      ..write(obj.type)
      ..writeByte(6)
      ..write(obj.head)
      ..writeByte(7)
      ..write(obj.tail)
      ..writeByte(8)
      ..write(obj.auRelease)
      ..writeByte(9)
      ..write(obj.euRelease)
      ..writeByte(10)
      ..write(obj.jpRelease)
      ..writeByte(11)
      ..write(obj.naRelease);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AmiiboAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
