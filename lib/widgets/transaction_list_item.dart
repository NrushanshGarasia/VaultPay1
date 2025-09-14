import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../constants/app_colors.dart';
import '../models/transaction.dart';

class TransactionListItem extends StatelessWidget {
  final Transaction transaction;

  const TransactionListItem({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.grey300.withValues(alpha: 0.3),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Transaction Icon
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: _getTransactionColor().withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              _getTransactionIcon(),
              color: _getTransactionColor(),
              size: 24,
            ),
          ),
          const SizedBox(width: 16),

          // Transaction Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _getTransactionTitle(),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  transaction.description ?? _getTransactionSubtitle(),
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: AppColors.grey600),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  DateFormat(
                    'MMM dd, yyyy • hh:mm a',
                  ).format(transaction.createdAt),
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppColors.grey500),
                ),
              ],
            ),
          ),

          // Amount and Status
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${_getAmountPrefix()}₹${transaction.amount.toStringAsFixed(2)}',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: _getAmountColor(),
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: _getStatusColor().withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  transaction.statusDisplayName,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: _getStatusColor(),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getTransactionTitle() {
    switch (transaction.type) {
      case TransactionType.send:
        return 'Sent to ${transaction.recipientName ?? 'Unknown'}';
      case TransactionType.receive:
        return 'Received from ${transaction.senderName ?? 'Unknown'}';
      case TransactionType.addMoney:
        return 'Added Money';
      case TransactionType.withdrawMoney:
        return 'Withdrawn Money';
      case TransactionType.payBill:
        return 'Bill Payment';
      case TransactionType.bookService:
        return 'Service Booking';
      case TransactionType.refund:
        return 'Refund';
    }
  }

  String _getTransactionSubtitle() {
    switch (transaction.type) {
      case TransactionType.send:
        return transaction.recipientPhone ?? '';
      case TransactionType.receive:
        return transaction.senderPhone ?? '';
      case TransactionType.addMoney:
        return 'Bank Transfer';
      case TransactionType.withdrawMoney:
        return 'Bank Transfer';
      case TransactionType.payBill:
        return 'Utility Bill';
      case TransactionType.bookService:
        return 'Service';
      case TransactionType.refund:
        return 'Refund';
    }
  }

  IconData _getTransactionIcon() {
    switch (transaction.type) {
      case TransactionType.send:
        return Icons.send;
      case TransactionType.receive:
        return Icons.call_received;
      case TransactionType.addMoney:
        return Icons.add_circle;
      case TransactionType.withdrawMoney:
        return Icons.remove_circle;
      case TransactionType.payBill:
        return Icons.receipt;
      case TransactionType.bookService:
        return Icons.book_online;
      case TransactionType.refund:
        return Icons.refresh;
    }
  }

  Color _getTransactionColor() {
    switch (transaction.type) {
      case TransactionType.send:
        return AppColors.error;
      case TransactionType.receive:
        return AppColors.success;
      case TransactionType.addMoney:
        return AppColors.success;
      case TransactionType.withdrawMoney:
        return AppColors.warning;
      case TransactionType.payBill:
        return AppColors.info;
      case TransactionType.bookService:
        return AppColors.primary;
      case TransactionType.refund:
        return AppColors.accent;
    }
  }

  String _getAmountPrefix() {
    switch (transaction.type) {
      case TransactionType.send:
      case TransactionType.withdrawMoney:
      case TransactionType.payBill:
      case TransactionType.bookService:
        return '-';
      case TransactionType.receive:
      case TransactionType.addMoney:
      case TransactionType.refund:
        return '+';
    }
  }

  Color _getAmountColor() {
    switch (transaction.type) {
      case TransactionType.send:
      case TransactionType.withdrawMoney:
      case TransactionType.payBill:
      case TransactionType.bookService:
        return AppColors.error;
      case TransactionType.receive:
      case TransactionType.addMoney:
      case TransactionType.refund:
        return AppColors.success;
    }
  }

  Color _getStatusColor() {
    switch (transaction.status) {
      case TransactionStatus.pending:
        return AppColors.warning;
      case TransactionStatus.completed:
        return AppColors.success;
      case TransactionStatus.failed:
        return AppColors.error;
      case TransactionStatus.cancelled:
        return AppColors.grey500;
      case TransactionStatus.refunded:
        return AppColors.info;
    }
  }
}
