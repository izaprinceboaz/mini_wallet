import 'package:flutter/material.dart';
import 'package:mini_wallet_mobile/providers/account_provider.dart';

class BuildAccounts extends StatelessWidget {
  const new({
    super.key,
    required this.provider,
  });

  final AccountProvider provider;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(12),
      itemCount: provider.accounts.length,
      itemBuilder: (context, index) {
        final account = provider.accounts[index];
        return Card(
          color: Colors.white,
          child: ListTile(
            leading: CircleAvatar(child: Text(account.name[0])),
            title: Text(account.name),
            subtitle: Text(account.accountNumber),
            trailing: Text(
              '${account.balance} RWF',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ),
        );
      },
    );
  }
}
