import '../../core/errors/failures.dart';
import '../../domain/entities/user_entity.dart';

abstract class UserRepository {
  Future<Result<UserEntity?>> getUser();
  Future<Result<UserEntity>> createUser(UserEntity user);
  Future<Result<UserEntity>> updateUser(UserEntity user);
  Future<Result<void>> deleteUser();
}
