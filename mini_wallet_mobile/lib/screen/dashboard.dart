import 'package:flutter/material.dart';
import 'package:mini_wallet_mobile/components/build_accounts.dart';
import 'package:mini_wallet_mobile/components/build_rejected_transfers.dart';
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

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Mini Wallet"),
          bottom: TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: "Accounts"),
              Tab(text: "Rejected Transfers"),
            ],
          ),
        ),
        body: Column(
          children: [
            if (provider.isLoading) LinearProgressIndicator(),
            if (provider.errorMessage != null) ...[
              Text(provider.errorMessage!, style: TextStyle(color: Colors.red)),
              TextButton(
                onPressed: provider.loadAccounts,
                child: Text("Try again"),
              ),
            ],
            Expanded(
              child: TabBarView(
                children: [
                  BuildAccounts(provider: provider),
                  BuildRejectedTransfers(provider: provider),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    "Total fees collected: ${provider.totalFees} RWF",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      icon: Icon(Icons.send),
                      label: Text("New Transfer"),
                      onPressed: provider.accounts.isEmpty ? null : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const TransferScreen()),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}