package rw.bk.mini_wallet.service;

import static org.junit.jupiter.api.Assertions.assertEquals;

import java.util.List;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import rw.bk.mini_wallet.io.CsvLoader;
import rw.bk.mini_wallet.model.Transfer;
import rw.bk.mini_wallet.model.TransferResult;
import rw.bk.mini_wallet.model.TransferStatus;

class WalletServiceTests {

    private WalletService walletService;

    // A new service for each test, so every test starts with the balances from the CSV.
    @BeforeEach
    void setUp() {
        walletService = new WalletService(new CsvLoader());
    }

    @Test
    void transferAtLimitIsFree() {
        assertEquals(0, walletService.calculateFee(10_000));
    }

    @Test
    void feeAboveLimitIsOnePercentRoundedDown() {
        assertEquals(200, walletService.calculateFee(20_000));
        assertEquals(100, walletService.calculateFee(10_001));
    }

    @Test
    void transferIsRejectedWhenBalanceCannotCoverFee() {
        // 1000123402 has 15,000: enough for the amount, but not for the 150 fee.
        TransferResult result = walletService.submitTransfer(
                new Transfer("X1", "1000123402", "1000123401", 15_000));

        assertEquals(TransferStatus.REJECTED, result.status());
        assertEquals(15_000, walletService.getAccount("1000123402").getBalance());
        assertEquals(250_000, walletService.getAccount("1000123401").getBalance());
    }

    @Test
    void batchGivesExpectedFeesRejectionsAndBalances() {
        List<TransferResult> results = walletService.makeTransfer();

        List<String> rejectedIds = results.stream()
                .filter(result -> result.status() == TransferStatus.REJECTED)
                .map(TransferResult::transferId)
                .toList();

        assertEquals(List.of("T03", "T04", "T05", "T06", "T07", "T09", "T15"), rejectedIds);
        assertEquals(5_147, results.get(results.size() - 1).totalFeesCollected());
        assertEquals(259_500, walletService.getAccount("1000123401").getBalance());
        assertEquals(50, walletService.getAccount("1000123409").getBalance());
    }

    @Test
    void runningBatchTwiceDoesNotMoveMoneyTwice() {
        walletService.makeTransfer();
        walletService.makeTransfer();

        assertEquals(259_500, walletService.getAccount("1000123401").getBalance());
    }
}
