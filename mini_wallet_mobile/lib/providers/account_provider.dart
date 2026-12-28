import 'package:flutter/material.dart';
import 'package:mini_wallet_mobile/api/Api.dart';
import 'package:mini_wallet_mobile/models/Account.dart';

class AccountProvider extends ChangeNotifier {
  final Api _api = Api();

  List<Account> accounts = [];
  

  Future<void> loadAccounts() async {

    try {
      accounts = await _api.getAccounts();
    } catch (e) {
      
    }
    notifyListeners();
  }
}