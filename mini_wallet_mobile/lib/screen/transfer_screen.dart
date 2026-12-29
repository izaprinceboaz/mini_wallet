import 'package:flutter/material.dart';
import 'package:mini_wallet_mobile/providers/account_provider.dart';
import 'package:provider/provider.dart';

class TransferScreen extends StatefulWidget {
  const TransferScreen({super.key});

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();

  String? _fromAccount;
  String? _toAccount;
  bool _isSending = false;
  bool _isAccepted = false;
  String _message = "";

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  String? _validateFromAccount(String? value) {
    if (value == null) {
      return "Select the sender";
    }
    return null;
  }

  String? _validateToAccount(String? value) {
    if (value == null) {
      return "Select the receiver";
    }
    if (value == _fromAccount) {
      return "Sender and receiver can't be the same";
    }
    return null;
  }

  String? _validateAmount(String? value) {
    final amount = int.tryParse(value ?? "");

    if (amount == null) {
      return "Enter a whole number";
    }
    if (amount <= 0) {
      return "Amount must be greater than 0 RWF";
    }
    return null;
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final provider = Provider.of<AccountProvider>(context, listen: false);

    setState(() {
      _isSending = true;
      _message = "";
    });

    bool isAccepted = false;
    String message;

    try {
      final result = await provider.sendTransfer(
        _fromAccount!,
        _toAccount!,
        int.parse(_amountController.text),
      );

      isAccepted = result.status == "ACCEPTED";
      message = isAccepted
          ? "Transfer accepted. Fee: ${result.fee} RWF"
          : "Transfer rejected: ${result.reason}";
    } catch (e) {
      message = "Could not confirm the transfer. Check the balances before trying again.";
    }

    if (!mounted) {
      return;
    }

    setState(() {
      _isSending = false;
      _isAccepted = isAccepted;
      _message = message;
    });
  }

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<AccountProvider>(context);

    final accountItems = provider.accounts.map((account) {
      return DropdownMenuItem(
        value: account.accountNumber,
        child: Text('${account.name} (${account.balance} RWF)'),
      );
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text("New Transfer"),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              DropdownButtonFormField<String>(
                isExpanded: true,
                decoration: InputDecoration(labelText: "From"),
                items: accountItems,
                onChanged: (value) => _fromAccount = value,
                validator: _validateFromAccount,
              ),
              SizedBox(height: 20,),
              DropdownButtonFormField<String>(
                isExpanded: true,
                decoration: InputDecoration(labelText: "To"),
                items: accountItems,
                onChanged: (value) => _toAccount = value,
                validator: _validateToAccount,
              ),
              SizedBox(height: 20,),
              TextFormField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: "Amount (RWF)"),
                validator: _validateAmount,
              ),
              SizedBox(height: 20,),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _isSending ? null : _submit,
                  child: Text(_isSending ? "Sending..." : "Send"),
                ),
              ),
              SizedBox(height: 20,),
              Text(
                _message,
                style: TextStyle(color: _isAccepted ? Colors.green : Colors.red),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
