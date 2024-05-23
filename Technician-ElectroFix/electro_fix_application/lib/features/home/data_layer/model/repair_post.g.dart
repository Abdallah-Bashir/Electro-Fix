// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repair_post.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RepairPost _$RepairPostFromJson(Map<String, dynamic> json) => RepairPost(
      repairPostID: (json['repairPostID'] as num).toInt(),
      userID: (json['userID'] as num).toInt(),
      deviceType: json['deviceType'] as String,
      description: json['description'] as String,
      location: json['location'] as String,
      address: json['address'] as String,
    );

Map<String, dynamic> _$RepairPostToJson(RepairPost instance) =>
    <String, dynamic>{
      'repairPostID': instance.repairPostID,
      'userID': instance.userID,
      'deviceType': instance.deviceType,
      'description': instance.description,
      'location': instance.location,
      'address': instance.address,
    };
