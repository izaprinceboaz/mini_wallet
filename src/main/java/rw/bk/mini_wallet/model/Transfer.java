package rw.bk.mini_wallet.model;

public class Transfer {
    private final String id;
    private final String fromAccount;
    private final String toAccount;
    private final long  amount;

    public Transfer(String id, String fromAccount, String toAccount, long amount) {
        this.id = id;
        this.toAccount = toAccount;
        this.fromAccount = fromAccount;
        this.amount = amount;
    }

    public String getId() {
        return id;
    }

    public String getToAccount() {
        return toAccount;
    }

    public String getFromAccount() {
        return fromAccount;
    }

    public long getAmount() {
        return amount;
    }
}
