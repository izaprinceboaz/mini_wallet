package rw.bk.mini_wallet.io;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.Map;

import org.springframework.stereotype.Component;

import java.util.List;

import rw.bk.mini_wallet.model.Account;
import rw.bk.mini_wallet.model.Transfer;

@Component
public class CsvLoader {

    Path accountPath = Path.of("data/accounts.csv");    
    public Map<String, Account> loadAccounts() throws IOException {
        
        List<String> lines = Files.readAllLines(accountPath);
        Map<String, Account> accounts = new LinkedHashMap<>();

        int linesLength = lines.size();

        for (int i = 1; i < linesLength; i++) {
            String line = lines.get(i).trim();

            if (line.isEmpty()) {
                continue;
            }

            String[] parts = line.split(",");
            String accountNumber = parts[0].trim();
            String name = parts[1].trim();
            long balance = Long.parseLong(parts[2].trim());

            accounts.put(accountNumber, new Account(accountNumber, name, balance));
        }

        System.out.println("Accounts: " + accounts);
        return accounts;
    }

    Path transfersPath = Path.of("data/transfers.csv");  
    public List<Transfer> loadTransfers() throws IOException {
        
        List<String> lines = Files.readAllLines(transfersPath);
        List<Transfer> transfers = new ArrayList<>();

        int linesLength = lines.size();

        for (int i = 1; i < linesLength; i++) {
            String line = lines.get(i).trim();

            if (line.isEmpty()) {
                continue;
            }

            String[] parts = line.split(",");
            String id = parts[0].trim();
            String fromAccount = parts[1].trim();
            String toAccount = parts[2].trim();
            long amount = Long.parseLong(parts[3].trim());

            transfers.add(new Transfer(id, fromAccount, toAccount, amount));
        }

        return  transfers;
    }
}
