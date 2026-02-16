import 'package:flutter/material.dart';
import '../data/models/user.dart';
import '../data/repositories/hospital_repository.dart';

class AuthViewModel extends ChangeNotifier {
  final HospitalRepository _repository;

  User? _currentUser;
  bool _isLoading = false;

  AuthViewModel(this._repository) {
    _init();
  }

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _currentUser != null;

  Future<void> _init() async {
    _setLoading(true);
    try {
      // Simulate auto-login
      _currentUser = await _repository.getCurrentUser();
    } catch (e) {
      debugPrint('Auth Init Error: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateProfile(String name, String phone) async {
    if (_currentUser == null) return;

    _setLoading(true);
    try {
      final updatedUser = User(
        id: _currentUser!.id,
        name: name,
        email: _currentUser!.email,
        phoneNumber: phone,
        profileImageUrl: _currentUser!.profileImageUrl,
      );
      _currentUser = await _repository.updateUserProfile(updatedUser);
      notifyListeners();
    } catch (e) {
      debugPrint('Update Profile Error: $e');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<void> logout() async {
    _currentUser = null;
    notifyListeners();
  }
}
