import 'package:flutter/material.dart';
import 'package:mini_wallet_mobile/api/Api.dart';
import 'package:mini_wallet_mobile/models/Account.dart';
import 'package:mini_wallet_mobile/models/TransferResult.dart';

class AccountProvider extends ChangeNotifier {
  final Api _api = Api();

  List<Account> accounts = [];
  int totalFees = 0;
  bool isLoading = false;
  String? errorMessage;

  Future<void> loadAccounts() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      accounts = await _api.getAccounts();
      final results = await _api.getTransferResults();
      if (results.isNotEmpty) {
        totalFees = results.last.totalFeesCollected;
      }
    } catch (e) {
      errorMessage = "Could not load the accounts. Check that the server is running.";
    }

    isLoading = false;
    notifyListeners();
  }

  Future<TransferResult> sendTransfer(String fromAccount, String toAccount, int amount) async {
    final result = await _api.sendTransfer(fromAccount, toAccount, amount);
    await loadAccounts();
    return result;
  }
}