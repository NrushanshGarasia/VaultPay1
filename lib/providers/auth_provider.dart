import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class AuthProvider extends ChangeNotifier {
  User? _currentUser;
  bool _isLoading = false;
  bool _isAuthenticated = false;
  String? _error;

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _isAuthenticated;
  String? get error => _error;

  AuthProvider() {
    _loadUserFromStorage();
  }

  Future<void> _loadUserFromStorage() async {
    _setLoading(true);
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString('current_user');
      if (userJson != null) {
        // In a real app, you would parse the JSON and create a User object
        // For now, we'll create a mock user
        _currentUser = User(
          id: '1',
          name: 'John Doe',
          email: 'john@example.com',
          phoneNumber: '+1234567890',
          balance: 1000.0,
          isVerified: true,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        _isAuthenticated = true;
      }
    } catch (e) {
      _setError('Failed to load user data');
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> login(String phoneNumber, String otp) async {
    _setLoading(true);
    _clearError();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Mock authentication - in real app, verify with backend
      if (otp == '123456') {
        _currentUser = User(
          id: '1',
          name: 'John Doe',
          email: 'john@example.com',
          phoneNumber: phoneNumber,
          balance: 1000.0,
          isVerified: true,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        _isAuthenticated = true;

        // Save to local storage
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(
          'current_user',
          _currentUser!.toJson().toString(),
        );
        await prefs.setBool('is_authenticated', true);

        notifyListeners();
        return true;
      } else {
        _setError('Invalid OTP');
        return false;
      }
    } catch (e) {
      _setError('Login failed. Please try again.');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> register(
    String name,
    String email,
    String phoneNumber,
    String otp,
  ) async {
    _setLoading(true);
    _clearError();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Mock registration - in real app, register with backend
      if (otp == '123456') {
        _currentUser = User(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: name,
          email: email,
          phoneNumber: phoneNumber,
          balance: 0.0,
          isVerified: true,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        _isAuthenticated = true;

        // Save to local storage
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(
          'current_user',
          _currentUser!.toJson().toString(),
        );
        await prefs.setBool('is_authenticated', true);

        notifyListeners();
        return true;
      } else {
        _setError('Invalid OTP');
        return false;
      }
    } catch (e) {
      _setError('Registration failed. Please try again.');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> logout() async {
    _setLoading(true);

    try {
      // Clear local storage
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('current_user');
      await prefs.remove('is_authenticated');

      _currentUser = null;
      _isAuthenticated = false;
      _clearError();

      notifyListeners();
    } catch (e) {
      _setError('Logout failed');
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> sendOTP(String phoneNumber) async {
    _setLoading(true);
    _clearError();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      // Mock OTP sending - in real app, send actual OTP
      return true;
    } catch (e) {
      _setError('Failed to send OTP');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> changePin(String currentPin, String newPin) async {
    _setLoading(true);
    _clearError();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Mock PIN validation and change - in real app, verify with backend
      // For demo purposes, accept any current PIN and change to new PIN
      if (currentPin.length == 4 && newPin.length == 4) {
        // Save new PIN to local storage
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('user_pin', newPin);

        // Update user's updatedAt timestamp
        if (_currentUser != null) {
          _currentUser = User(
            id: _currentUser!.id,
            name: _currentUser!.name,
            email: _currentUser!.email,
            phoneNumber: _currentUser!.phoneNumber,
            balance: _currentUser!.balance,
            isVerified: _currentUser!.isVerified,
            createdAt: _currentUser!.createdAt,
            updatedAt: DateTime.now(),
          );

          // Save updated user to storage
          await prefs.setString(
            'current_user',
            _currentUser!.toJson().toString(),
          );
        }

        notifyListeners();
        return true;
      } else {
        _setError('Invalid PIN format');
        return false;
      }
    } catch (e) {
      _setError('Failed to change PIN. Please try again.');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> verifyPin(String pin) async {
    try {
      // Get stored PIN from local storage
      final prefs = await SharedPreferences.getInstance();
      final storedPin = prefs.getString('user_pin');

      // For demo purposes, if no PIN is stored, accept any 4-digit PIN
      if (storedPin == null) {
        return pin.length == 4;
      }

      return pin == storedPin;
    } catch (e) {
      return false;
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
