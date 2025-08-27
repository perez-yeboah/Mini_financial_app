class TransactionModel {
  final String title;
  final String type; // deposit, withdraw, invest
  final double amount;
  final DateTime date;

  TransactionModel({
    required this.title,
    required this.type,
    required this.amount,
    required this.date,
  });
}
