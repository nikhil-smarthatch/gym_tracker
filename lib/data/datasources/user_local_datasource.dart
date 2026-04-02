import 'package:hive/hive.dart';
import '../../core/errors/exceptions.dart';
import '../models/user_model.dart';

abstract class UserLocalDataSource {
  Future<UserModel?> getUser();
  Future<void> saveUser(UserModel user);
  Future<void> deleteUser();
}

class UserLocalDataSourceImpl implements UserLocalDataSource {
  final Box<UserModel> _box;

  UserLocalDataSourceImpl(this._box);

  @override
  Future<UserModel?> getUser() async {
    try {
      if (_box.isEmpty) return null;
      return _box.getAt(0);
    } catch (e) {
      throw CacheException('Failed to get user: $e');
    }
  }

  @override
  Future<void> saveUser(UserModel user) async {
    try {
      if (_box.isEmpty) {
        await _box.add(user);
      } else {
        await _box.putAt(0, user);
      }
    } catch (e) {
      throw CacheException('Failed to save user: $e');
    }
  }

  @override
  Future<void> deleteUser() async {
    try {
      await _box.clear();
    } catch (e) {
      throw CacheException('Failed to delete user: $e');
    }
  }
}
