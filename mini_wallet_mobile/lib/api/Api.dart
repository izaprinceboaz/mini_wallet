import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mini_wallet_mobile/models/Account.dart';

class Api {
  
  static const String _baseUrl = "http://10.0.2.2:8080/api";

  Future<Account> getAccount(String accountNumber) async{
    final response = await http.get(
      Uri.parse('$_baseUrl/accounts/$accountNumber'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load account (${response.statusCode})');
    }

    return Account.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }
}