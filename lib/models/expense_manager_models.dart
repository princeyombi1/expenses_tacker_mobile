//EXPENSE
class Expense{
  final String id, categoryId, payee, note, tag;
  final DateTime date;
  final double amount;

  Expense({
    required this.id,
    required this.amount,
    required this.categoryId,
    required this.payee,
    required this.note,
    required this.date,
    required this.tag,
  });
  factory Expense.fromJson(Map<String, dynamic> json){
    return Expense(
        id: json['id'],
        amount: json['amount'],
        categoryId: json['categoryId'],
        payee: json['payee'],
        note: json['note'],
        date: DateTime.parse(json['date']),
        tag: json['tag']
    );
  }
  Map<String, dynamic> toJson(){
    return {
      'id': id,
      'amount': amount,
      'categoryId': categoryId,
      'payee': payee,
      'note': note,
      'date': date.toIso8601String(),
      'tag': tag
    };
  }

  @override
  String toString() {
    return 'Expense(amount: $amount, payee: $payee, date: ${date.toLocal().toString().split(' ')[0]})';
  }
}

//CATEGORY
class Category{
  final String id, name;

  Category({
    required this.id,
    required this.name,
  });
  factory Category.fromJson(Map<String, dynamic> json){
    return Category(
      id: json['id'],
      name: json['name'],
    );
  }
  Map<String, dynamic> toJson(){
    return {
      'id': id,
      'name': name,
    };
  }
}

//TAG
class Tag{
  final String id, name;

  Tag({
    required this.id,
    required this.name,
  });
  factory Tag.fromJson(Map<String, dynamic> json){
    return Tag(
      id: json['id'],
      name: json['name'],
    );
  }
  Map<String, dynamic> toJson(){
    return {
      'id': id,
      'name': name,
    };
  }
}