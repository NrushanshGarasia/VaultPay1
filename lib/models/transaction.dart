enum TransactionType {
  send,
  receive,
  addMoney,
  withdrawMoney,
  payBill,
  bookService,
  refund,
}

enum TransactionStatus { pending, completed, failed, cancelled, refunded }

class Transaction {
  final String id;
  final String userId;
  final TransactionType type;
  final TransactionStatus status;
  final double amount;
  final String? description;
  final String? reference;
  final String? recipientId;
  final String? recipientName;
  final String? recipientPhone;
  final String? recipientUpiId;
  final String? senderId;
  final String? senderName;
  final String? senderPhone;
  final String? senderUpiId;
  final double? transactionFee;
  final String? paymentMethod;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Map<String, dynamic>? metadata;

  Transaction({
    required this.id,
    required this.userId,
    required this.type,
    required this.status,
    required this.amount,
    this.description,
    this.reference,
    this.recipientId,
    this.recipientName,
    this.recipientPhone,
    this.recipientUpiId,
    this.senderId,
    this.senderName,
    this.senderPhone,
    this.senderUpiId,
    this.transactionFee,
    this.paymentMethod,
    required this.createdAt,
    required this.updatedAt,
    this.metadata,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      type: TransactionType.values.firstWhere(
        (e) => e.toString() == 'TransactionType.${json['type']}',
        orElse: () => TransactionType.send,
      ),
      status: TransactionStatus.values.firstWhere(
        (e) => e.toString() == 'TransactionStatus.${json['status']}',
        orElse: () => TransactionStatus.pending,
      ),
      amount: (json['amount'] ?? 0.0).toDouble(),
      description: json['description'],
      reference: json['reference'],
      recipientId: json['recipientId'],
      recipientName: json['recipientName'],
      recipientPhone: json['recipientPhone'],
      recipientUpiId: json['recipientUpiId'],
      senderId: json['senderId'],
      senderName: json['senderName'],
      senderPhone: json['senderPhone'],
      senderUpiId: json['senderUpiId'],
      transactionFee: json['transactionFee']?.toDouble(),
      paymentMethod: json['paymentMethod'],
      createdAt: DateTime.parse(
        json['createdAt'] ?? DateTime.now().toIso8601String(),
      ),
      updatedAt: DateTime.parse(
        json['updatedAt'] ?? DateTime.now().toIso8601String(),
      ),
      metadata: json['metadata'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'type': type.toString().split('.').last,
      'status': status.toString().split('.').last,
      'amount': amount,
      'description': description,
      'reference': reference,
      'recipientId': recipientId,
      'recipientName': recipientName,
      'recipientPhone': recipientPhone,
      'recipientUpiId': recipientUpiId,
      'senderId': senderId,
      'senderName': senderName,
      'senderPhone': senderPhone,
      'senderUpiId': senderUpiId,
      'transactionFee': transactionFee,
      'paymentMethod': paymentMethod,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'metadata': metadata,
    };
  }

  Transaction copyWith({
    String? id,
    String? userId,
    TransactionType? type,
    TransactionStatus? status,
    double? amount,
    String? description,
    String? reference,
    String? recipientId,
    String? recipientName,
    String? recipientPhone,
    String? recipientUpiId,
    String? senderId,
    String? senderName,
    String? senderPhone,
    String? senderUpiId,
    double? transactionFee,
    String? paymentMethod,
    DateTime? createdAt,
    DateTime? updatedAt,
    Map<String, dynamic>? metadata,
  }) {
    return Transaction(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      type: type ?? this.type,
      status: status ?? this.status,
      amount: amount ?? this.amount,
      description: description ?? this.description,
      reference: reference ?? this.reference,
      recipientId: recipientId ?? this.recipientId,
      recipientName: recipientName ?? this.recipientName,
      recipientPhone: recipientPhone ?? this.recipientPhone,
      recipientUpiId: recipientUpiId ?? this.recipientUpiId,
      senderId: senderId ?? this.senderId,
      senderName: senderName ?? this.senderName,
      senderPhone: senderPhone ?? this.senderPhone,
      senderUpiId: senderUpiId ?? this.senderUpiId,
      transactionFee: transactionFee ?? this.transactionFee,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      metadata: metadata ?? this.metadata,
    );
  }

  String get typeDisplayName {
    switch (type) {
      case TransactionType.send:
        return 'Send Money';
      case TransactionType.receive:
        return 'Receive Money';
      case TransactionType.addMoney:
        return 'Add Money';
      case TransactionType.withdrawMoney:
        return 'Withdraw Money';
      case TransactionType.payBill:
        return 'Pay Bill';
      case TransactionType.bookService:
        return 'Book Service';
      case TransactionType.refund:
        return 'Refund';
    }
  }

  String get statusDisplayName {
    switch (status) {
      case TransactionStatus.pending:
        return 'Pending';
      case TransactionStatus.completed:
        return 'Completed';
      case TransactionStatus.failed:
        return 'Failed';
      case TransactionStatus.cancelled:
        return 'Cancelled';
      case TransactionStatus.refunded:
        return 'Refunded';
    }
  }

  @override
  String toString() {
    return 'Transaction(id: $id, type: $type, status: $status, amount: $amount)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Transaction && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
