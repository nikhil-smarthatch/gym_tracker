import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/entities.dart';
import '../../domain/usecases/usecases.dart';
import 'repository_providers.dart';

final uuidProvider = Provider((ref) => const Uuid());

final userNotifierProvider =
    StateNotifierProvider<UserNotifier, AsyncValue<UserEntity?>>((ref) {
  return UserNotifier(ref: ref);
});

class UserNotifier extends StateNotifier<AsyncValue<UserEntity?>> {
  final Ref _ref;

  UserNotifier({
    required Ref ref,
  })  : _ref = ref,
        super(const AsyncValue.loading()) {
    loadUser();
  }

  Future<void> loadUser() async {
    state = const AsyncValue.loading();
    try {
      final repository = await _ref.read(userRepositoryProvider.future);
      final useCase = GetUser(repository);
      final result = await useCase();
      result.fold(
        (failure) => state = AsyncValue.error(failure.message, StackTrace.current),
        (user) => state = AsyncValue.data(user),
      );
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }

  Future<void> createUser(UserEntity user) async {
    state = const AsyncValue.loading();
    try {
      final repository = await _ref.read(userRepositoryProvider.future);
      final useCase = CreateUser(repository);
      final result = await useCase(user);
      result.fold(
        (failure) => state = AsyncValue.error(failure.message, StackTrace.current),
        (user) => state = AsyncValue.data(user),
      );
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }

  Future<void> updateUser(UserEntity user) async {
    state = const AsyncValue.loading();
    try {
      final repository = await _ref.read(userRepositoryProvider.future);
      final useCase = UpdateUser(repository);
      final result = await useCase(user);
      result.fold(
        (failure) => state = AsyncValue.error(failure.message, StackTrace.current),
        (user) => state = AsyncValue.data(user),
      );
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }

  Future<void> deleteUser() async {
    state = const AsyncValue.loading();
    try {
      final repository = await _ref.read(userRepositoryProvider.future);
      final useCase = DeleteUser(repository);
      final result = await useCase();
      result.fold(
        (failure) => state = AsyncValue.error(failure.message, StackTrace.current),
        (_) => state = const AsyncValue.data(null),
      );
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }
}
