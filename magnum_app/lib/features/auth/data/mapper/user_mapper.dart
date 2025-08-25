import 'package:firebase_auth/firebase_auth.dart';
import 'package:magnum_app/features/auth/domain/entities/user.dart';

class UserMapper {
  static UserEntity toEntity(UserCredential user) {
    return UserEntity(
      email: user.user!.email!,
      id: user.user!.uid,
      name: user.user?.displayName,
      photoUrl: user.user?.photoURL!,
    );
  }

  static Map<String, dynamic> toMap(UserCredential user) {
    return <String, dynamic>{
      'email': user.user!.email,
      'id': user.user!.uid,
      'name': user.user?.displayName,
      'photoUrl': user.user?.photoURL,
    };
  }

  static Map<String, dynamic> toJson(UserEntity user) {
    return {
      'email': user.email,
      'name': user.name,
      'postCount': user.postCount,
      'age': user.age,
      'tastes': user.tastes,
      'imageUrl': user.imageUrl,
    };
  }

  static UserEntity toMapEntity(Map<String, dynamic> json) {
    return UserEntity(
      email: json['email'],
      id: json['id'],
      name: json['name'],
      photoUrl: json['photoUrl'],
      postCount: json['postCount'],
      age: json['age'],
      tastes: json['tastes'],
    );
  }
}
