import 'package:flutter/material.dart';
import 'package:mini_wallet_mobile/api/Api.dart';
import 'package:mini_wallet_mobile/models/Account.dart';
import 'package:mini_wallet_mobile/models/TransferResult.dart';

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

  // Errors are not caught here, so the form can show them to the user.
  Future<TransferResult> sendTransfer(String fromAccount, String toAccount, int amount) async {
    final result = await _api.sendTransfer(fromAccount, toAccount, amount);
    await loadAccounts();
    return result;
  }
}