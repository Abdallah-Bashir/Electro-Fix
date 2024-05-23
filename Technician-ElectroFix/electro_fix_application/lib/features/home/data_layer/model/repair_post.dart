import 'package:json_annotation/json_annotation.dart';
part 'repair_post.g.dart';

@JsonSerializable()
class RepairPost {
  late int repairPostID;
  late int userID;
  late String deviceType;
  late String description;
  late String location;
  late String address;
 

  RepairPost({
    required this.repairPostID,
    required this.userID,
    required this.deviceType,
    required this.description,
    required this.location,
    required this.address,
    
  });

  factory RepairPost.fromJson(Map<String, dynamic> json) =>
      _$RepairPostFromJson(json);

  Map<String, dynamic> toJson() => _$RepairPostToJson(this);
}
