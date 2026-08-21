
import 'package:api_integrations/core/network/api_exception.dart';
import 'package:api_integrations/modal/user.dart';
import 'package:api_integrations/services/user_services.dart';
import 'package:flutter/foundation.dart';


enum UserStatus {
  initial,
  loading,
  success,
  empty,
  error,
}

class UserProvider extends ChangeNotifier {
  final UserService _service;

  UserProvider(this._service);

  List<User> _users = [];

  UserStatus _status = UserStatus.initial;

  String? _errorMessage;

  bool _isSubmitting = false;
  bool _isDeleting = false;

  List<User> get users => List.unmodifiable(_users);

  UserStatus get status => _status;

  String? get errorMessage => _errorMessage;

  bool get isSubmitting => _isSubmitting;

  bool get isDeleting => _isDeleting;

  Future<void> fetchUsers() async {
    _status = UserStatus.loading;
    _errorMessage = null;

    notifyListeners();

    try {
      final users = await _service.getUsers();

      _users = users;

      _status = _users.isEmpty
          ? UserStatus.empty
          : UserStatus.success;
    } on ApiException catch (e) {
      _status = UserStatus.error;
      _errorMessage = e.message;
    } catch (_) {
      _status = UserStatus.error;
      _errorMessage = 'Unable to load users.';
    }

    notifyListeners();
  }

  Future<bool> createUser(User user) async {
    _isSubmitting = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final createdUser =
          await _service.createUser(user);

      _users.insert(0, createdUser);

      _isSubmitting = false;

      notifyListeners();

      return true;
    } on ApiException catch (e) {
      _isSubmitting = false;
      _errorMessage = e.message;

      notifyListeners();

      return false;
    } catch (_) {
      _isSubmitting = false;
      _errorMessage = 'Failed to create user.';

      notifyListeners();

      return false;
    }
  }

  Future<bool> updateUser(User user) async {
    _isSubmitting = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final updatedUser =
          await _service.updateUser(user);

      final index = _users.indexWhere(
        (item) => item.id == user.id,
      );

      if (index != -1) {
        _users[index] = updatedUser;
      }

      _isSubmitting = false;

      notifyListeners();

      return true;
    } on ApiException catch (e) {
      _isSubmitting = false;
      _errorMessage = e.message;

      notifyListeners();

      return false;
    } catch (_) {
      _isSubmitting = false;
      _errorMessage = 'Failed to update user.';

      notifyListeners();

      return false;
    }
  }

  Future<bool> deleteUser(int id) async {
    _isDeleting = true;
    _errorMessage = null;

    notifyListeners();

    try {
      await _service.deleteUser(id);

      _users.removeWhere(
        (user) => user.id == id,
      );

      _isDeleting = false;

      _status = _users.isEmpty
          ? UserStatus.empty
          : UserStatus.success;

      notifyListeners();

      return true;
    } on ApiException catch (e) {
      _isDeleting = false;
      _errorMessage = e.message;

      notifyListeners();

      return false;
    } catch (_) {
      _isDeleting = false;
      _errorMessage = 'Failed to delete user.';

      notifyListeners();

      return false;
    }
  }
}
