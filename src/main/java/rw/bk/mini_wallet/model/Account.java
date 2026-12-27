package rw.bk.mini_wallet.model;

public class Account {
    private final String accountNumber;
    private final String name;
    private long balance;

    public Account(String accountNumber, String name, long balance) {
        this.accountNumber = accountNumber;
        this.name = name;
        this.balance = balance;
    }

    public String getAccountNumber() {
        return accountNumber;
    }

    public String getName() {
        return name;
    }

    public long getBalance() {
        return balance;
    }

    public void setBalance(long balance) {
        this.balance = balance;
    }

    public void debit(long amount) {
        this.balance -= amount ;
    }

    public void credit(long amount) {
        this.balance += amount ;
    }
}
