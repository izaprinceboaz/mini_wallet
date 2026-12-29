import 'package:flutter/material.dart';
import 'package:mini_wallet_mobile/providers/account_provider.dart';

class BuildRejectedTransfers extends StatelessWidget {
  const new({
    super.key,
    required this.provider,
  });

  final AccountProvider provider;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(12),
      itemCount: provider.rejectedTransfers.length,
      itemBuilder: (context, index) {
        final transfer = provider.rejectedTransfers[index];
        return Card(
          color: Colors.white,
          child: ListTile(
            leading: Icon(Icons.cancel, color: Colors.red),
            title: Text('Transfer ${transfer.transferId}'),
            subtitle: Text(transfer.reason),
          ),
        );
      },
    );
  }
}