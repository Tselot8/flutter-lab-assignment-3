import 'package:json_annotation/json_annotation.dart';
import 'photo.dart';

part 'album.g.dart';

@JsonSerializable()
class Album {
  final int id;
  final String title;
  @JsonKey(name: 'userId')
  final int userId;
  @JsonKey(defaultValue: [])
  final List<Photo> photos;

  Album({
    required this.id,
    required this.title,
    required this.userId,
    this.photos = const [],
  });

  factory Album.fromJson(Map<String, dynamic> json) => _$AlbumFromJson(json);
  Map<String, dynamic> toJson() => _$AlbumToJson(this);
}