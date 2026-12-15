
class ExpenseModel {

  int? id;
  String title;
  String desc;
  int amount;
  int type;
  String category;
  String createdAt;

  ExpenseModel({
    this.id,
    required this.title,
    required this.desc,
    required this.amount,
    required this.type,
    required this.category,
    required this.createdAt,
  });


  Map<String, dynamic> toMap() {

    return {
      'id': id,
      'title': title,
      'desc': desc,
      'amount': amount,
      'type': type,
      'category': category,
      'created_at': createdAt,
    };

  }


  factory ExpenseModel.fromMap(Map<String, dynamic> map) {

    return ExpenseModel(
      id: map['id'],
      title: map['title'],
      desc: map['desc'],
      amount: map['amount'],
      type: map['type'],
      category: map['category'] ?? 'Other',
      createdAt: map['created_at'],
    );

  }

}
