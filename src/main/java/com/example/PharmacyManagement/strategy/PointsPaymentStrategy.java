package com.example.PharmacyManagement.strategy;

/**
 * Concrete Strategy - Points Payment
 * 
 * Handles payment using loyalty points (for premium members only).
 * In a real system, this might:
 * - Verify premium membership status
 * - Check points balance
 * - Redeem points for payment
 * - Update loyalty points database
 */
public class PointsPaymentStrategy implements PaymentStrategy {
    
    @Override
    public boolean pay(double amount, String patientId) {
        System.out.println("==========================================");
        System.out.println("POINTS PAYMENT PROCESSING");
        System.out.println("==========================================");
        System.out.println("Patient ID: " + patientId);
        System.out.println("Amount: Rs. " + String.format("%.2f", amount));
        System.out.println("Payment Method: Loyalty Points Redemption");
        System.out.println("Note: Points already deducted in membership logic");
        System.out.println("==========================================");
        
        // Points are already handled in the membership logic
        // This just confirms the points payment
        return true; // Payment successful
    }
    
    @Override
    public String getMethodName() {
        return "POINTS";
    }
}

