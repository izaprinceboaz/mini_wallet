package rw.bk.mini_wallet.controller;

import java.util.List;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import rw.bk.mini_wallet.model.Account;
import rw.bk.mini_wallet.model.Transfer;
import rw.bk.mini_wallet.model.TransferResult;
import rw.bk.mini_wallet.service.WalletService;

@RestController
@RequestMapping("/api")
public class WalletController {
    
    private final WalletService walletService;

    public WalletController(WalletService walletService) {
        this.walletService = walletService;
    }

    @GetMapping("/account")
    public List<Account> getAccounts() {
        return walletService.getAccounts();
    }

    @GetMapping("/account/{accountNumber}")
    public Account getAccount(@PathVariable String accountNumber) {
        return walletService.getAccount(accountNumber);
    }

    @GetMapping("/transfer")
    public List<TransferResult> makeTransfer(){
        return walletService.makeTransfer();
    }

    @PostMapping("/transfers")
    public TransferResult createTransfer(@RequestBody Transfer transfer) {
        return walletService.submitTransfer(transfer);
    }
}
