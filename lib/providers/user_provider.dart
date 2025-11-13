import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../services/api_services.dart';

class UserProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  List<User> _users = [];
  bool _isLoading = false;

  List<User> get users => _users;
  bool get isLoading => _isLoading;

  Future<void> loadUsers() async {
    _isLoading = true;
    notifyListeners();

    try {
      _users = await _apiService.getUsers();
    } catch (e) {
      throw e;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addUser(User user) async {
    try {
      final newUser = await _apiService.createUser(user);
      _users.add(newUser);
      notifyListeners();
    } catch (e) {
      throw e;
    }
  }

  Future<void> updateUser(String id, User user) async {
    try {
      final updatedUser = await _apiService.updateUser(id, user);
      final index = _users.indexWhere((u) => u.key == id);
      if (index != -1) {
        _users[index] = updatedUser;
        notifyListeners();
      }
    } catch (e) {
      throw e;
    }
  }

  Future<void> deleteUser(String key) async {
    try {
      await _apiService.deleteUser(key);
      _users.removeWhere((user) => user.key == key);
      notifyListeners();
    } catch (e) {
      throw e;
    }
  }
}