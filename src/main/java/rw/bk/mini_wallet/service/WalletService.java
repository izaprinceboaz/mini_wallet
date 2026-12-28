package rw.bk.mini_wallet.service;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Service;

import rw.bk.mini_wallet.io.CsvLoader;
import rw.bk.mini_wallet.model.Account;
import rw.bk.mini_wallet.model.Transfer;
import rw.bk.mini_wallet.model.TransferResult;
import rw.bk.mini_wallet.model.TransferStatus;

@Service
public class WalletService {

    private static final long FREE_TRANSFER_LIMIT = 10_000L;
    private final Map<String, Account> accounts;
    private final List<Transfer> transfers;
    
    public long calculateFee(long amount) {
        if (amount <= FREE_TRANSFER_LIMIT) {
            return 0L;
        }
        return amount / 100L;
    }

    public WalletService(CsvLoader csvLoader) {
        try {
            this.accounts = csvLoader.loadAccounts();
            this.transfers = csvLoader.loadTransfers();
        } catch (IOException e) {
            throw new IllegalStateException("Could not load accounts CSV", e);
        }
    }

    public TransferResult proccessTransfer(Map<String, Account> accounts, Transfer transfer,long totalFeesCollected) {
        
        String id = transfer.getId();
        String fromAccount = transfer.getFromAccount();
        String toAccount = transfer.getToAccount();
        long amount = transfer.getAmount();


        if ( amount <= 0) {
            return new TransferResult(id, TransferStatus.REJECTED, 0,0,0, "Amount must be greater than 0 RWF", totalFeesCollected);
        }

        if ( fromAccount == null || toAccount == null) {
            return  new TransferResult(id, TransferStatus.REJECTED, 0,0,0, "Sender and Receiver account numbers must available", totalFeesCollected);
        }

        if (fromAccount.equals(toAccount)) {
            return new TransferResult(id, TransferStatus.REJECTED, 0,0,0,"Sender and Receiver accounts cant be the same.", totalFeesCollected);
        }

        Account sender = accounts.get(fromAccount);
        Account receiver = accounts.get(toAccount);

        if (sender == null) {
            return new TransferResult(id, TransferStatus.REJECTED, 0,0,0,"Sender account doesnt exist"+ sender, totalFeesCollected);
        } else if (receiver == null) {
            return new TransferResult(id, TransferStatus.REJECTED, 0,0,0,"Receiver account doesnt exist"+ receiver, totalFeesCollected);
        } 

        long fee = calculateFee(amount);
        long totalDebited = amount + fee;
        long balance = sender.getBalance();

        if (balance < totalDebited ) {
            return new TransferResult(id, TransferStatus.REJECTED, 0,0,0,"Sender doesnt have enough funds", totalFeesCollected);
        }

        sender.debit(totalDebited);
        receiver.credit(amount);


        totalFeesCollected += fee;

        return new TransferResult(id, TransferStatus.ACCEPTED, amount, fee, totalDebited, "Transaction successful.", totalFeesCollected);
    }

    public Account getAccount(String accountNumber) {
        return accounts.get(accountNumber);
    }

    public List<Account> getAccounts() {
        return new ArrayList<>(accounts.values());
    }

    public List<TransferResult> makeTransfer() {
        List<TransferResult> results = new ArrayList<>();
        long totalFeesCollected = 0L;

        for (Transfer transfer : transfers) {
            TransferResult result = proccessTransfer(accounts, transfer, totalFeesCollected);
            totalFeesCollected = result.totalFeesCollected();
            results.add(result);
        }

        return results;
    }
    
}
