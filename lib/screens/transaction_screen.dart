import 'package:flutter/material.dart';
import '../models/transaction_model.dart';

class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = [
      TransactionModel(
        title: "Deposit from MTN MoMo",
        type: "deposit",
        amount: 2000.0,
        date: DateTime.now().subtract(const Duration(hours: 1)),
      ),
      TransactionModel(
        title: "Bought Bitcoin",
        type: "invest",
        amount: -500.0,
        date: DateTime.now().subtract(const Duration(hours: 3)),
      ),
      TransactionModel(
        title: "Withdrawal to Bank",
        type: "withdraw",
        amount: -1200.0,
        date: DateTime.now().subtract(const Duration(days: 1)),
      ),
      TransactionModel(
        title: "Deposit from Vodafone Cash",
        type: "deposit",
        amount: 1500.0,
        date: DateTime.now().subtract(const Duration(days: 2)),
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF0F2027),
      appBar: AppBar(
        title: const Text(
          "Transactions",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: transactions.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final tx = transactions[index];
          final isPositive = tx.amount > 0;

          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: _getTypeColor(tx.type).withOpacity(0.2),
                  child: Icon(
                    _getTypeIcon(tx.type),
                    color: _getTypeColor(tx.type),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tx.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        "${tx.date.day}/${tx.date.month}/${tx.date.year} • ${tx.date.hour}:${tx.date.minute.toString().padLeft(2, '0')}",
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  "${isPositive ? "+" : "-"} GHS ${tx.amount.abs().toStringAsFixed(2)}",
                  style: TextStyle(
                    color: isPositive ? Colors.greenAccent : Colors.redAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  IconData _getTypeIcon(String type) {
    switch (type) {
      case "deposit":
        return Icons.arrow_downward;
      case "withdraw":
        return Icons.arrow_upward;
      case "invest":
        return Icons.trending_up;
      default:
        return Icons.swap_horiz;
    }
  }

  Color _getTypeColor(String type) {
    switch (type) {
      case "deposit":
        return Colors.greenAccent;
      case "withdraw":
        return Colors.redAccent;
      case "invest":
        return Colors.blueAccent;
      default:
        return Colors.grey;
    }
  }
}
