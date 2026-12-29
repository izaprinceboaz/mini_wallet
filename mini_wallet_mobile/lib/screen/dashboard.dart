import 'package:flutter/material.dart';
import 'package:mini_wallet_mobile/providers/account_provider.dart';
import 'package:mini_wallet_mobile/screen/transfer_screen.dart';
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
          if (provider.errorMessage != null) ...[
            Text(provider.errorMessage!, style: TextStyle(color: Colors.red)),
            TextButton(
              onPressed: provider.loadAccounts,
              child: Text("Try again"),
            ),
          ],
          if (provider.isLoading) LinearProgressIndicator(),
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
          Text("Rejected Transfers"),
          if (provider.errorMessage != null) ...[
            Text(provider.errorMessage!, style: TextStyle(color: Colors.red)),
            TextButton(
              onPressed: provider.loadAccounts,
              child: Text("Try again"),
            ),
          ],
          if (provider.isLoading) LinearProgressIndicator(),
          Expanded(
            child: ListView.builder(
              itemCount: provider.rejectedTransfers.length,
              itemBuilder: (context, index) {
                final transfers = provider.rejectedTransfers[index];
                return ListTile(
                  title: Text('Transfer ID: ${transfers.transferId}'),
                  subtitle: Text('Reason: ${transfers.reason}'),
                  trailing: Text(transfers.status),
                );
              }
              ),
          ),
          SizedBox(height: 20,),          
          Text("Total fees collected: ${provider.totalFees} RWF"),
          SizedBox(height: 20,),
          ElevatedButton(
            onPressed: provider.accounts.isEmpty ? null : () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TransferScreen()),
              );
            },
            child: Text("New Transfer"),
          ),
          SizedBox(height: 40,),
        ],
      ),
    );
  }
}