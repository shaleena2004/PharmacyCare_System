package com.example.PharmacyManagement.service;

import com.example.PharmacyManagement.controller.PaymentController;
import com.example.PharmacyManagement.model.Patient;
import com.example.PharmacyManagement.model.Payment;
import com.example.PharmacyManagement.model.Prescription;
import com.example.PharmacyManagement.model.PointsTransaction;
import com.example.PharmacyManagement.repository.PaymentRepository;
import com.example.PharmacyManagement.repository.PatientRepository;
import com.example.PharmacyManagement.repository.PrescriptionRepository;
import com.example.PharmacyManagement.repository.PointsTransactionRepository;
import com.example.PharmacyManagement.strategy.PaymentProcessor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

/**
 * PAYMENT PROCESSING SERVICE
 * 
 * Handles all payment/cashier operations:
 * - Bill calculation
 * - Payment processing (Cash, Card, Points)
 * - Transaction recording
 * - Prescription status updates
 * 
 * Team: Cashier/Payment Team
 * 
 * Note: Delegates loyalty operations to LoyaltyService
 */
@Service
public class PaymentService {

    private final PaymentRepository paymentRepository;
    private final PatientRepository patientRepository;
    private final PrescriptionRepository prescriptionRepository;
    private final PointsTransactionRepository pointsTransactionRepository;
    private final PaymentProcessor paymentProcessor; // Strategy Pattern: Context object
    private final LoyaltyService loyaltyService; // Loyalty operations delegate

    // ========== PAYMENT CONFIGURATION ==========
    
    // Minimum bill amount to save in database (bills below this won't be stored)
    private final double minimumBillStorageValue = 100.0;

    @Autowired
    public PaymentService(PaymentRepository paymentRepository,
                          PatientRepository patientRepository,
                          PrescriptionRepository prescriptionRepository,
                          PointsTransactionRepository pointsTransactionRepository,
                          PaymentProcessor paymentProcessor,
                          LoyaltyService loyaltyService) {
        this.paymentRepository = paymentRepository;
        this.patientRepository = patientRepository;
        this.prescriptionRepository = prescriptionRepository;
        this.pointsTransactionRepository = pointsTransactionRepository;
        this.paymentProcessor = paymentProcessor;
        this.loyaltyService = loyaltyService;
    }

    // ========== CONFIGURATION GETTERS (delegated to LoyaltyService) ==========
    
    public double getMembershipFee() {
        return loyaltyService.getMembershipFee();
    }

    public int getMinimumPointsBalance() {
        return loyaltyService.getMinimumPointsBalance();
    }

    public double getPointsToRupeeRate() {
        return loyaltyService.getPointsToRupeeRate();
    }

    public double getMinimumBillStorageValue() {
        return minimumBillStorageValue;
    }

    public List<Payment> searchByUserId(String userId) {
        return paymentRepository.findByPatientUserId(userId);
    }

    public List<Payment> searchByPatientName(String name) {
        return paymentRepository.findByPatientNameContainingIgnoreCase(name);
    }

    // ======================================================================
    // OLD markPaid() method REMOVED - now using Strategy Pattern
    // All payment processing now goes through processPaymentWithMembership()
    // which uses the Strategy Pattern implementation
    // ======================================================================

    @Transactional
    public PaymentController.PaymentResult processPaymentWithMembership(
            String patientId,
            String paymentMethod,
            String posId,
            int pointsUsed,
            boolean addMembership,
            List<PaymentController.PrescriptionItemRequest> prescriptionItems) {

        PaymentController.PaymentResult result = new PaymentController.PaymentResult(false);

        try {
            // Get patient
            Optional<Patient> patientOpt = patientRepository.findByUserId(patientId);
            if (patientOpt.isEmpty()) {
                result.setErrorMessage("Patient not found");
                return result;
            }

            Patient patient = patientOpt.get();

            // Calculate totals
            double subtotal = prescriptionItems.stream()
                    .mapToDouble(item -> item.getQuantity() * item.getPrice())
                    .sum();

            // ========== LOYALTY: MEMBERSHIP ENROLLMENT ==========
            double membershipFee = 0.0;
            if (addMembership && !patient.isPremiumMember()) {
                membershipFee = loyaltyService.getMembershipFee();
                loyaltyService.upgradeToPremium(patient);
            }

            // ========== LOYALTY: POINTS REDEMPTION ==========
            double pointsDiscount = 0.0;
            int adjustedPointsUsed = 0;
            
            if (pointsUsed > 0) {
                // Validate points redemption using LoyaltyService
                double billBeforePoints = subtotal + membershipFee;
                LoyaltyService.PointsRedemptionResult validation = 
                    loyaltyService.validatePointsRedemption(patient, pointsUsed, billBeforePoints);
                
                if (!validation.isValid()) {
                    result.setErrorMessage(validation.getErrorMessage());
                    return result;
                }
                
                // Use validated/adjusted points
                adjustedPointsUsed = validation.getAdjustedPoints();
                pointsDiscount = validation.getDiscountAmount();
            }

            double finalTotal = Math.max(0, subtotal + membershipFee - pointsDiscount);

            // ========== STRATEGY PATTERN IMPLEMENTATION ==========
            // Step 1: Select the appropriate payment strategy based on payment method
            System.out.println("\n===============================================");
            System.out.println("   STRATEGY PATTERN - PAYMENT PROCESSING");
            System.out.println("===============================================");
            
            // If points fully cover the payment, use POINTS strategy
            String actualPaymentMethod = paymentMethod;
            if (finalTotal == 0 && pointsDiscount > 0) {
                actualPaymentMethod = "POINTS";
                System.out.println("Payment fully covered by points redemption");
            }
            
            try {
                paymentProcessor.setStrategy(actualPaymentMethod);
            } catch (Exception e) {
                result.setErrorMessage("Invalid payment method: " + e.getMessage());
                return result;
            }
            
            // ========== EXECUTE PAYMENT USING SELECTED STRATEGY ==========
            // Step 2: Process payment using the selected strategy
            // Execute this BEFORE checking minimum bill value to ensure strategy pattern is demonstrated
            boolean paymentSuccess = paymentProcessor.processPayment(finalTotal, patientId);
            
            if (!paymentSuccess) {
                result.setErrorMessage("Payment processing failed using " + paymentProcessor.getMethodName());
                return result;
            }
            
            System.out.println("\nPayment completed successfully using: " + paymentProcessor.getMethodName());
            System.out.println("===============================================\n");

            // ========== LOYALTY: CALCULATE POINTS EARNED ==========
            int pointsEarned = loyaltyService.calculatePointsEarned(patient, finalTotal);

            // Check if transaction value is sufficient for storage (using configured minimum)
            // Use original bill amount (before points discount) to determine if payment should be stored
            double originalBillAmount = subtotal + membershipFee;
            
            if (originalBillAmount < minimumBillStorageValue) {
                // Still update prescription statuses and patient points without creating payment record
                List<Long> prescriptionIds = prescriptionItems.stream()
                        .map(PaymentController.PrescriptionItemRequest::getPrescriptionId)
                        .filter(id -> id != null)
                        .collect(Collectors.toList());

                for (Long prescriptionId : prescriptionIds) {
                    Optional<Prescription> prescriptionOpt = prescriptionRepository.findById(prescriptionId);
                    if (prescriptionOpt.isPresent()) {
                        Prescription prescription = prescriptionOpt.get();
                        prescription.setStatus("COMPLETED");
                        prescriptionRepository.save(prescription);
                    }
                }

                // Save updated patient (for points changes)
                patientRepository.save(patient);

                // Return success without creating payment record
                result.setSuccess(true);
                result.setReceiptId("LOW-VALUE-" + System.currentTimeMillis());
                result.setFinalTotal(finalTotal);
                result.setPointsEarned(pointsEarned);
                return result;
            }

            // Find existing PENDING payment or create new one
            List<Payment> existingPayments = paymentRepository.findByPatientUserId(patientId);
            Payment payment = existingPayments.stream()
                    .filter(p -> "PENDING".equals(p.getPaymentStatus()))
                    .findFirst()
                    .orElse(new Payment());

            // Update payment details
            payment.setPatient(patient);
            payment.setPaymentMethod(paymentProcessor.getMethodName());
            payment.setPosId(posId);
            payment.setOriginalTotal(subtotal);
            payment.setMembershipFee(membershipFee);
            payment.setPointsUsed(adjustedPointsUsed);
            payment.setPointsDiscount(pointsDiscount);
            payment.setTotal(finalTotal);
            payment.setPointsEarned(pointsEarned);
            payment.setPaymentStatus("PAID");
            payment.setPaymentDate(LocalDateTime.now());

            // Final safety check before saving to database
            double billAmountCheck = payment.getOriginalTotal() + payment.getMembershipFee();
            if (billAmountCheck < minimumBillStorageValue) {
                throw new IllegalStateException("Cannot store bills under Rs. " + minimumBillStorageValue);
            }
            
            Payment savedPayment = paymentRepository.save(payment);

            // ========== LOYALTY: RECORD POINTS TRANSACTIONS ==========
            // Redeem points (if any were used)
            if (adjustedPointsUsed > 0) {
                loyaltyService.redeemPoints(patient, adjustedPointsUsed, savedPayment.getId());
            }

            // Award points (if any were earned)
            if (pointsEarned > 0) {
                loyaltyService.awardPoints(patient, pointsEarned, savedPayment.getId());
            }

            // Update prescription statuses
            List<Long> prescriptionIds = prescriptionItems.stream()
                    .map(PaymentController.PrescriptionItemRequest::getPrescriptionId)
                    .filter(id -> id != null)
                    .collect(Collectors.toList());

                for (Long prescriptionId : prescriptionIds) {
                    Optional<Prescription> prescriptionOpt = prescriptionRepository.findById(prescriptionId);
                    if (prescriptionOpt.isPresent()) {
                        Prescription prescription = prescriptionOpt.get();
                        prescription.setStatus("COMPLETED");
                        prescriptionRepository.save(prescription);
                    }
                }

            // Save updated patient
            patientRepository.save(patient);

            // Success response
            result.setSuccess(true);
            result.setReceiptId("RCP-" + savedPayment.getId() + "-" + System.currentTimeMillis());
            result.setPointsEarned(pointsEarned);
            result.setFinalTotal(finalTotal);

        } catch (Exception e) {
            System.err.println("Payment processing error: " + e.getMessage());
            e.printStackTrace();
            result.setErrorMessage("Payment processing failed: " + e.getMessage());
        }

        return result;
    }

    public Optional<Payment> findById(Long id) {
        return paymentRepository.findById(id);
    }

    public List<Payment> getAllPayments() {
        return paymentRepository.findAll();
    }

    public List<Payment> getPaidPayments() {
        return paymentRepository.findByPaymentStatus("PAID");
    }

    public List<Payment> getPendingPayments() {
        return paymentRepository.findByPaymentStatus("PENDING");
    }

    public List<Payment> getRecentPayments(int limit) {
        return paymentRepository.findPaidPaymentsOrderByDateDesc()
                .stream()
                .limit(limit)
                .collect(Collectors.toList());
    }

    @Transactional
    public void deleteBill(Long billId) {
        try {
            // Get the payment before deleting to access patient info
            Optional<Payment> paymentOpt = paymentRepository.findById(billId);
            if (paymentOpt.isPresent()) {
                Payment payment = paymentOpt.get();
                String patientUserId = payment.getPatient().getUserId();
                
                // First, delete related points transactions to avoid foreign key constraint
                try {
                    List<PointsTransaction> pointsTransactions = pointsTransactionRepository.findByReferencePaymentId(billId);
                    if (!pointsTransactions.isEmpty()) {
                        for (PointsTransaction pt : pointsTransactions) {
                            pointsTransactionRepository.delete(pt);
                        }
                    }
                } catch (Exception e) {
                    System.err.println("Error deleting points transactions: " + e.getMessage());
                    // Continue with deletion even if points transactions deletion fails
                }
                
                // FIXED: Do NOT update prescription statuses when deleting a payment
                // The original logic was incorrect - it was marking ALL prescriptions for the patient
                // as PAYMENT_PENDING, even if they were never part of the deleted payment.
                // This caused the issue where deleting a bill would show unrelated prescriptions
                // as unpaid in the cashier view.
                // 
                // The correct behavior is to only delete the payment record without affecting
                // prescription statuses, since we don't have a reliable way to determine which
                // specific prescriptions were part of the deleted payment.
                
                // Delete the payment
                paymentRepository.deleteById(billId);
            }
        } catch (Exception e) {
            System.err.println("Error deleting bill: " + e.getMessage());
            e.printStackTrace();
            throw e;
        }
    }
}
