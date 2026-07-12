class Transaction {
  String? title;
  String? date;
  double? amount;

  Transaction({
    this.title,
    this.date,
    this.amount,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'date': date,
      'amount': amount,
    };
  }

  factory Transaction.fromMap(Map<String, dynamic> map) {
    return Transaction(
      title: map['title'],
      date: map['date'],
      amount: (map['amount'] as num).toDouble(),
    );
  }
}