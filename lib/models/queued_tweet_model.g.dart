// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'queued_tweet_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class QueuedTweetModelAdapter extends TypeAdapter<QueuedTweetModel> {
  @override
  final int typeId = 1;

  @override
  QueuedTweetModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return QueuedTweetModel(
      content: fields[0] as String,
      scheduledTime: fields[1] as DateTime?,
      imagePaths: (fields[2] as List).cast<String>(),
      accountId: fields[3] as int,
      queuedAt: fields[4] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, QueuedTweetModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.content)
      ..writeByte(1)
      ..write(obj.scheduledTime)
      ..writeByte(2)
      ..write(obj.imagePaths)
      ..writeByte(3)
      ..write(obj.accountId)
      ..writeByte(4)
      ..write(obj.queuedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QueuedTweetModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
