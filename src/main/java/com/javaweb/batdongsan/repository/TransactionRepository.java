package com.javaweb.batdongsan.repository;

import com.javaweb.batdongsan.entity.Transaction;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Repository
public interface TransactionRepository extends JpaRepository<Transaction, Long> {

    @Query("SELECT COUNT(t) FROM Transaction t")
    long countTotalTransactions();

    @Query("SELECT COUNT(t) FROM Transaction t WHERE t.transactionDate BETWEEN :startDate AND :endDate")
    long countTransactionsByDateRange(LocalDateTime startDate, LocalDateTime endDate);

    @Query("SELECT COALESCE(SUM(t.price), 0) FROM Transaction t")
    BigDecimal sumTotalRevenue();

    @Query("SELECT COALESCE(SUM(t.price), 0) FROM Transaction t WHERE t.transactionDate BETWEEN :startDate AND :endDate")
    BigDecimal sumRevenueByDateRange(LocalDateTime startDate, LocalDateTime endDate);
}