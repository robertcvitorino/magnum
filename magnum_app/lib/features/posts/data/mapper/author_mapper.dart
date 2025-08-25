import 'package:magnum_app/features/posts/domain/entities/author_entity.dart';

class AuthorMapper {
  static AuthorEntity toEntity(Map<String, dynamic> json) {
    return AuthorEntity(
      id: json['id'],
      name: json['name'],
      username: json['username'],
      email: json['email'],
    );
  }
}