import 'package:flutter/foundation.dart';
import '../models/transaction.dart';

class TransactionProvider extends ChangeNotifier {
  List<Transaction> _transactions = [];
  bool _isLoading = false;
  String? _error;

  List<Transaction> get transactions => _transactions;
  bool get isLoading => _isLoading;
  String? get error => _error;

  TransactionProvider() {
    _loadMockTransactions();
  }

  void _loadMockTransactions() {
    // Mock transactions for demo
    _transactions = [
      Transaction(
        id: '1',
        userId: '1',
        type: TransactionType.receive,
        status: TransactionStatus.completed,
        amount: 500.0,
        description: 'Payment from John',
        recipientId: '1',
        recipientName: 'John Doe',
        senderName: 'Alice Smith',
        senderPhone: '+1234567890',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        updatedAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      Transaction(
        id: '2',
        userId: '1',
        type: TransactionType.send,
        status: TransactionStatus.completed,
        amount: 200.0,
        description: 'Payment to Bob',
        senderId: '1',
        senderName: 'John Doe',
        recipientName: 'Bob Johnson',
        recipientPhone: '+0987654321',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        updatedAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      Transaction(
        id: '3',
        userId: '1',
        type: TransactionType.addMoney,
        status: TransactionStatus.completed,
        amount: 1000.0,
        description: 'Added money from bank',
        senderId: '1',
        senderName: 'John Doe',
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        updatedAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      Transaction(
        id: '4',
        userId: '1',
        type: TransactionType.payBill,
        status: TransactionStatus.completed,
        amount: 150.0,
        description: 'Electricity bill payment',
        senderId: '1',
        senderName: 'John Doe',
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
        updatedAt: DateTime.now().subtract(const Duration(days: 3)),
      ),
    ];
  }

  Future<void> loadTransactions() async {
    _setLoading(true);
    _clearError();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      // In a real app, fetch from API
      notifyListeners();
    } catch (e) {
      _setError('Failed to load transactions');
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> sendMoney({
    required String recipientPhone,
    required String recipientName,
    required double amount,
    String? description,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      final transaction = Transaction(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        userId: '1', // Current user ID
        type: TransactionType.send,
        status: TransactionStatus.completed,
        amount: amount,
        description: description,
        recipientPhone: recipientPhone,
        recipientName: recipientName,
        senderId: '1',
        senderName: 'John Doe', // Current user name
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      _transactions.insert(0, transaction);
      notifyListeners();

      return true;
    } catch (e) {
      _setError('Failed to send money');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> receiveMoney({
    required String senderPhone,
    required String senderName,
    required double amount,
    String? description,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      final transaction = Transaction(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        userId: '1', // Current user ID
        type: TransactionType.receive,
        status: TransactionStatus.completed,
        amount: amount,
        description: description,
        senderPhone: senderPhone,
        senderName: senderName,
        recipientId: '1',
        recipientName: 'John Doe', // Current user name
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      _transactions.insert(0, transaction);
      notifyListeners();

      return true;
    } catch (e) {
      _setError('Failed to receive money');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  List<Transaction> getRecentTransactions({int limit = 5}) {
    return _transactions.take(limit).toList();
  }

  List<Transaction> getTransactionsByType(TransactionType type) {
    return _transactions.where((t) => t.type == type).toList();
  }

  List<Transaction> getTransactionsByStatus(TransactionStatus status) {
    return _transactions.where((t) => t.status == status).toList();
  }

  double getTotalSent() {
    return _transactions
        .where((t) => t.type == TransactionType.send)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double getTotalReceived() {
    return _transactions
        .where((t) => t.type == TransactionType.receive)
        .fold(0.0, (sum, t) => sum + t.amount);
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
