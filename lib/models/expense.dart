class Expense {
  int? id;
  String title;
  double amount;
  String date; // format: 'yyyy-MM-dd'

  Expense({
    this.id,
    required this.title,
    required this.amount,
    required this.date,
  });

  // Konversi dari Map (saat baca dari DB)
  factory Expense.fromMap(Map<String, dynamic> map) {
    return Expense(
      id: map['id'],
      title: map['title'],
      amount: map['amount'].toDouble(),
      date: map['date'],
    );
  }

  // Konversi ke Map (saat simpan ke DB)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'date': date,
    };
  }
}