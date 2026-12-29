import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_wallet_mobile/main.dart';
import 'package:mini_wallet_mobile/models/Account.dart';
import 'package:mini_wallet_mobile/models/TransferResult.dart';
import 'package:mini_wallet_mobile/providers/account_provider.dart';
import 'package:provider/provider.dart';

class FakeAccountProvider extends AccountProvider {
  int sentTransfers = 0;

  FakeAccountProvider() {
    accounts = const [
      Account(accountNumber: "1", name: "Aline", balance: 50000),
      Account(accountNumber: "2", name: "Eric", balance: 1000),
    ];
  }

  @override
  Future<TransferResult> sendTransfer(String fromAccount, String toAccount, int amount) async {
    sentTransfers++;
    return TransferResult(
      transferId: "M1",
      status: "ACCEPTED",
      amount: amount,
      fee: 200,
      totalDebited: amount + 200,
      reason: "Transaction successful.",
      totalFeesCollected: 200,
    );
  }
}

Future<FakeAccountProvider> openTransferScreen(WidgetTester tester) async {
  final provider = FakeAccountProvider();

  await tester.pumpWidget(
    ChangeNotifierProvider<AccountProvider>.value(
      value: provider,
      child: const MyApp(),
    ),
  );
  await tester.tap(find.text("New Transfer"));
  await tester.pumpAndSettle();

  return provider;
}

Future<void> selectAccount(WidgetTester tester, String field, String account) async {
  await tester.tap(find.widgetWithText(DropdownButtonFormField<String>, field));
  await tester.pumpAndSettle();
  await tester.tap(find.text(account).last);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Dashboard shows the balances', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider<AccountProvider>.value(
        value: FakeAccountProvider(),
        child: const MyApp(),
      ),
    );

    expect(find.text("Aline"), findsOneWidget);
    expect(find.text("50000 RWF"), findsOneWidget);
  });

  testWidgets('Empty form is not sent', (WidgetTester tester) async {
    final provider = await openTransferScreen(tester);

    await tester.tap(find.text("Send"));
    await tester.pumpAndSettle();

    expect(find.text("Select the sender"), findsOneWidget);
    expect(find.text("Select the receiver"), findsOneWidget);
    expect(find.text("Enter a whole number"), findsOneWidget);
    expect(provider.sentTransfers, 0);
  });

  testWidgets('Same account and zero amount are not sent', (WidgetTester tester) async {
    final provider = await openTransferScreen(tester);

    await selectAccount(tester, "From", "Aline (50000 RWF)");
    await selectAccount(tester, "To", "Aline (50000 RWF)");
    await tester.enterText(find.byType(TextFormField), "0");
    await tester.tap(find.text("Send"));
    await tester.pumpAndSettle();

    expect(find.text("Sender and receiver can't be the same"), findsOneWidget);
    expect(find.text("Amount must be greater than 0 RWF"), findsOneWidget);
    expect(provider.sentTransfers, 0);
  });

  testWidgets('Valid transfer is sent and shows the fee', (WidgetTester tester) async {
    final provider = await openTransferScreen(tester);

    await selectAccount(tester, "From", "Aline (50000 RWF)");
    await selectAccount(tester, "To", "Eric (1000 RWF)");
    await tester.enterText(find.byType(TextFormField), "20000");
    await tester.tap(find.text("Send"));
    await tester.pumpAndSettle();

    expect(find.text("Transfer accepted. Fee: 200 RWF"), findsOneWidget);
    expect(provider.sentTransfers, 1);
  });
}
