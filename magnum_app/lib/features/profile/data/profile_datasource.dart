import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import 'package:magnum_app/core/erros/exception.dart';
import 'package:magnum_app/features/auth/data/mapper/user_mapper.dart';
import 'package:magnum_app/features/auth/domain/entities/user.dart';

abstract interface class IProfileDatasource {
  Future<void> createUserProfile({required String uid, required UserEntity user});
  Future<UserEntity> getUserProfile({required String uid});
}

@LazySingleton(as: IProfileDatasource)
class ProfileDatasourceImpl implements IProfileDatasource {
  final FirebaseFirestore _firestore;
  ProfileDatasourceImpl({required FirebaseFirestore firestore}) : _firestore = firestore;

  @override
  Future<void> createUserProfile({required String uid, required UserEntity user}) async {
    final data = UserMapper.toJson(user);
    await _firestore.collection('users').doc(uid).set(data);
  }

  @override
  Future<UserEntity> getUserProfile({required String uid}) async {
    final docSnapshot = await _firestore.collection('users').doc(uid).get();

    if (docSnapshot.exists && docSnapshot.data() != null) {
      final data = UserMapper.toMapEntity(docSnapshot.data()!);
      return data;
    } else {
      throw ServerFailure(message: 'Perfil de usuário não encontrado.');
    }
  }
}