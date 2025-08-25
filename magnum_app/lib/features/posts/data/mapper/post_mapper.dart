import 'package:magnum_app/features/posts/domain/entities/post_entity.dart';

class PostMapper {
  static PostEntity toEntity(Map<String, dynamic> json) {
    return PostEntity(
      id: json['id'].toString(),
      title: json['title'] ?? '',
      body: json['body'] ?? '',
      userId: json['userId'].toString(),
    );
  }
}