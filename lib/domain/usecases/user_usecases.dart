import '../../core/errors/failures.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/user_repository.dart';

class GetUser {
  final UserRepository _repository;

  GetUser(this._repository);

  Future<Result<UserEntity?>> call() => _repository.getUser();
}

class CreateUser {
  final UserRepository _repository;

  CreateUser(this._repository);

  Future<Result<UserEntity>> call(UserEntity user) =>
      _repository.createUser(user);
}

class UpdateUser {
  final UserRepository _repository;

  UpdateUser(this._repository);

  Future<Result<UserEntity>> call(UserEntity user) =>
      _repository.updateUser(user);
}

class DeleteUser {
  final UserRepository _repository;

  DeleteUser(this._repository);

  Future<Result<void>> call() => _repository.deleteUser();
}
