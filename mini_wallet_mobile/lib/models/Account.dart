class Account {
  final String accountNumber;
  final String name;
  final int balance;

  const Account({
    required this.accountNumber,
    required this.name,
    required this.balance
  }); 

  factory Account.fromJson(Map<String, dynamic> json) {
    return Account(
      accountNumber: json['accountNumber'] as String,
      name: json['name'] as String,
      balance: json['balance'] as int,
    );
  }
}