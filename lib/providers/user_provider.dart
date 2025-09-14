import 'package:flutter/foundation.dart';
import '../models/user.dart';

class UserProvider extends ChangeNotifier {
  User? _user;
  bool _isLoading = false;
  String? _error;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;

  void setUser(User user) {
    _user = user;
    notifyListeners();
  }

  Future<void> updateProfile({
    String? name,
    String? email,
    String? profileImage,
  }) async {
    if (_user == null) return;

    _setLoading(true);
    _clearError();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      _user = _user!.copyWith(
        name: name ?? _user!.name,
        email: email ?? _user!.email,
        profileImage: profileImage ?? _user!.profileImage,
        updatedAt: DateTime.now(),
      );

      notifyListeners();
    } catch (e) {
      _setError('Failed to update profile');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateBalance(double newBalance) async {
    if (_user == null) return;

    _user = _user!.copyWith(balance: newBalance, updatedAt: DateTime.now());

    notifyListeners();
  }

  Future<void> addMoney(double amount) async {
    if (_user == null) return;

    _setLoading(true);
    _clearError();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      final newBalance = _user!.balance + amount;
      await updateBalance(newBalance);
    } catch (e) {
      _setError('Failed to add money');
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> withdrawMoney(double amount) async {
    if (_user == null || _user!.balance < amount) {
      _setError('Insufficient balance');
      return false;
    }

    _setLoading(true);
    _clearError();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      final newBalance = _user!.balance - amount;
      await updateBalance(newBalance);
      return true;
    } catch (e) {
      _setError('Failed to withdraw money');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }
}
