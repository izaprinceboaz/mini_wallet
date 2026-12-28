import 'package:flutter/material.dart';
import 'package:mini_wallet_mobile/providers/account_provider.dart';
import 'package:provider/provider.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<AccountProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Mini Wallet"),
      ),
      body: Column(
        children: [
          Text("Account Balances"),
          Expanded(
            child: ListView.builder(
              itemCount: provider.accounts.length,
              itemBuilder: (context, index) {
                final account = provider.accounts[index];
                return ListTile(
                  title: Text(account.name),
                  subtitle: Text(account.accountNumber),
                  trailing: Text('${account.balance} RWF'),
                );
              }
              ),
          ),
          SizedBox(height: 20,),          
          Text("Total fees collected"),
          
        ],
      ),
    );
  }
}