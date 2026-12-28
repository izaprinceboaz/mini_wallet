package rw.bk.mini_wallet.model;

public record TransferResult(
    String transferId,
    TransferStatus status,
    long amount,
    long fee,
    long totalDebited,
    String reason,
    long totalFeesCollected
) {}
