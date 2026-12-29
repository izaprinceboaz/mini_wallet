import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mini_wallet_mobile/models/Account.dart';
import 'package:mini_wallet_mobile/models/TransferResult.dart';

class Api {
  
  static const String _baseUrl = String.fromEnvironment(
    'API_URL',
    defaultValue: 'http://10.0.2.2:8080',
  );

  Future<List<Account>> getAccounts() async {
    final response = await http.get(
      Uri.parse('$_baseUrl/accounts')
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load account (${response.statusCode})');
    }
    
    final list = jsonDecode(response.body) as List<dynamic>;
    return list
        .map((item) => Account.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<Account> getAccount(String accountNumber) async{
    final response = await http.get(
      Uri.parse('$_baseUrl/accounts/$accountNumber'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load account (${response.statusCode})');
    }

    return Account.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  Future<List<TransferResult>> getTransferResults() async {
    final response = await http.get(
      Uri.parse('$_baseUrl/transfer')
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load transfers (${response.statusCode})');
    }

    final list = jsonDecode(response.body) as List<dynamic>;
    return list
        .map((item) => TransferResult.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<TransferResult> sendTransfer(String fromAccount, String toAccount, int amount) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/transfers'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'id': 'M${DateTime.now().millisecondsSinceEpoch}',
        'fromAccount': fromAccount,
        'toAccount': toAccount,
        'amount': amount,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to send transfer (${response.statusCode})');
    }

    return TransferResult.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }
}