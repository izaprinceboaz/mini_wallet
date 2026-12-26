package rw.bk.mini_wallet.service;

import org.springframework.stereotype.Service;

@Service
public class WalletService {

    private static final long FREE_TRANSFER_LIMIT = 10_000L;
    
    public long calculateFee(long amount) {
        if (amount <= FREE_TRANSFER_LIMIT) {
            return 0L;
        }
        return amount / 100L;
    }

    
}
