# Mini Wallet

A small Spring Boot program that processes a batch of transfers between accounts, applies the bank's rules and reports the result. It also has a small REST API and a Flutter mobile app (Part B: Frontend / mobile) that shows balances and has a transfer form.

## How to run

You need Java 17 or newer. Maven is included through the wrapper. Run the commands from the project root, because the program reads `data/accounts.csv` and `data/transfers.csv` from there.

### The Backend

| |  |
|---|---|
| Run the program | `.\mvnw.cmd spring-boot:run` |
| Run the tests | `.\mvnw.cmd test` |

On startup, the program processes the transfers and prints the final balances, total fees and rejected transfers. The API then stays available at `http://localhost:8080` until you press Ctrl+C.

In the terminal you can see the Brief Report of the account balances, Total fees collected and the rejected transfers.

### The Frontend

Start the backend first, then open a second terminal.

| |  |
|---|---|
| First go inside | `cd mini_wallet_mobile` |
| Get dependencies | `flutter pub get` |
| Run on the Android emulator | `flutter run` |
| Run on a real phone | `flutter run --dart-define=API_URL=http://YOUR-PC-IP:8080` |
| Run the tests | `flutter test` |

A real phone must be on the same network as the computer.

## API

| Method | Path | Description |
|---|---|---|
| GET | `/accounts` | List all accounts |
| GET | `/accounts/{accountNumber}` | Get one account |
| GET | `/transfer` | List the results of all processed transfers |
| POST | `/transfers` | Make a transfer |

Example body for `POST /transfers`:

```json
{
  "id": "T16",
  "fromAccount": "1000123401",
  "toAccount": "1000123408",
  "amount": 20000
}
```

The response shows whether the transfer was `ACCEPTED` or `REJECTED`, the fee and the reason.

`GET /accounts/{accountNumber}` returns HTTP 404 if the account does not exist.

## Assumptions

- Amounts are whole francs, so they are stored as `long` rather than decimals.
- The 1% fee applies to the full amount, not only the part above 10,000 RWF.
- A rejected transfer changes no balances and has no fee.
- If a transfer breaks several rules, only the first reason found is reported. The order is: amount, same account, account exists, balance.
- The CSV files are well formed.
- A transfer rejected by a bank rule still returns HTTP 200, with the status and reason in the body.
- Data is kept in memory, so restarting the program resets the balances to the CSV values.

## What I would improve

- Store the accounts and transfers in a database, so the balances are kept after a restart.
- Reject a transfer whose id was already used, so a repeated request does not move the money twice.
