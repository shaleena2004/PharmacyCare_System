package com.example.PharmacyManagement.controller;

import com.example.PharmacyManagement.model.Patient;
import com.example.PharmacyManagement.model.Payment;
import com.example.PharmacyManagement.model.Prescription;
import com.example.PharmacyManagement.service.PaymentService;
import com.example.PharmacyManagement.service.PatientService;
import com.example.PharmacyManagement.service.PrescriptionService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/cashier")
public class PaymentController {

    private final PaymentService paymentService;
    private final PatientService patientService;
    private final PrescriptionService prescriptionService;

    @Autowired
    public PaymentController(PaymentService paymentService,
                             PatientService patientService,
                             PrescriptionService prescriptionService) {
        this.paymentService = paymentService;
        this.patientService = patientService;
        this.prescriptionService = prescriptionService;
    }

    /* dashboard */
    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model, RedirectAttributes redirectAttributes) {
        // Validate cashier session
        Object userRole = session.getAttribute("userRole");
        if (userRole == null || !"cashier".equalsIgnoreCase((String) userRole)) {
            redirectAttributes.addFlashAttribute("error", "Please login as cashier to access this page");
            return "redirect:/login";
        }
        
        // Add user information to model
        Object userObj = session.getAttribute("loggedInUser");
        if (userObj != null) {
            model.addAttribute("user", userObj);
        }
        // Expose backend-configured values to the view
        model.addAttribute("membershipFee", paymentService.getMembershipFee());
        model.addAttribute("minimumPointsBalance", paymentService.getMinimumPointsBalance());
        model.addAttribute("pointsToRupeeRate", paymentService.getPointsToRupeeRate());
        
        return "cashier-dashboard";
    }

    @GetMapping("/search")
    public String search(@RequestParam(required = false) String query,
                         @RequestParam(required = false) String selectedPatientId,
                         Model model) {
        List<Patient> patients;

        if (query != null && !query.trim().isEmpty()) {
            try {
                patients = patientService.searchPatientsByNameOrPhone(query.trim());
                model.addAttribute("query", query.trim());
            } catch (Exception e) {
                patients = List.of();
                model.addAttribute("searchError", "Error searching patients: " + e.getMessage());
            }
        } else {
            patients = List.of();
            model.addAttribute("query", "");
        }

        model.addAttribute("patients", patients);
        model.addAttribute("membershipFee", paymentService.getMembershipFee());
        model.addAttribute("minimumPointsBalance", paymentService.getMinimumPointsBalance());
        model.addAttribute("pointsToRupeeRate", paymentService.getPointsToRupeeRate());

        if (selectedPatientId != null && !selectedPatientId.trim().isEmpty()) {
            model.addAttribute("selectedPatientId", selectedPatientId.trim());
        }

        return "cashier-dashboard";
    }

    @GetMapping("/prescriptions/{patientUserId}")
    @ResponseBody
    public ResponseEntity<?> getPatientPrescriptions(@PathVariable String patientUserId) {
        try {
            Optional<Patient> patientOpt = patientService.findByUserId(patientUserId);
            if (patientOpt.isEmpty()) {
                return ResponseEntity.notFound().build();
            }

            List<Prescription> prescriptions = prescriptionService.getPendingPrescriptionsByPatient(patientUserId);
            List<PrescriptionDTO> prescriptionDTOs = prescriptions.stream()
                    .map(this::convertToPrescriptionDTO)
                    .collect(Collectors.toList());

            return ResponseEntity.ok(prescriptionDTOs);
        } catch (Exception e) {
            Map<String, Object> errorResponse = new HashMap<>();
            errorResponse.put("error", "Failed to load prescriptions");
            errorResponse.put("message", e.getMessage());
            errorResponse.put("patientId", patientUserId);

            return ResponseEntity.internalServerError().body(errorResponse);
        }
    }

    private PrescriptionDTO convertToPrescriptionDTO(Prescription prescription) {
        PrescriptionDTO dto = new PrescriptionDTO();
        dto.setId(prescription.getId());
        dto.setQty(prescription.getQty());
        dto.setStatus(prescription.getStatus());

        // Convert medicine to DTO
        if (prescription.getMedicine() != null) {
            MedicineDTO medicineDTO = new MedicineDTO();
            medicineDTO.setId(prescription.getMedicine().getId());
            medicineDTO.setName(prescription.getMedicine().getName());
            medicineDTO.setPrice(prescription.getMedicine().getPrice());
            medicineDTO.setType(prescription.getMedicine().getType());
            medicineDTO.setCompany(prescription.getMedicine().getCompany());
            medicineDTO.setCategory(prescription.getMedicine().getCategory());
            dto.setMedicine(medicineDTO);
        }

        return dto;
    }

    @GetMapping("/debug/prescriptions/{patientUserId}")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> debugPrescriptions(@PathVariable String patientUserId) {
        Map<String, Object> debug = new HashMap<>();

        try {
            // Check if patient exists
            Optional<Patient> patient = patientService.findByUserId(patientUserId);
            debug.put("patientExists", patient.isPresent());
            if (patient.isPresent()) {
                debug.put("patientName", patient.get().getName());
                debug.put("patientPremium", patient.get().isPremiumMember());
                debug.put("patientPoints", patient.get().getTotalPoints());
            }

            // Get all prescriptions for this patient
            List<Prescription> allPrescriptions = prescriptionService.getPrescriptionsByPatient(patientUserId);
            debug.put("totalPrescriptions", allPrescriptions.size());

            // Get pending prescriptions
            List<Prescription> pendingPrescriptions = prescriptionService.getPendingPrescriptionsByPatient(patientUserId);
            debug.put("pendingPrescriptions", pendingPrescriptions.size());

            // Get prescription details
            debug.put("prescriptionDetails", pendingPrescriptions.stream().map(p -> {
                Map<String, Object> details = new HashMap<>();
                details.put("id", p.getId());
                details.put("status", p.getStatus());
                details.put("qty", p.getQty());
                if (p.getMedicine() != null) {
                    details.put("medicineName", p.getMedicine().getName());
                    details.put("medicinePrice", p.getMedicine().getPrice());
                    details.put("medicineType", p.getMedicine().getType());
                    details.put("medicineCompany", p.getMedicine().getCompany());
                    details.put("medicineCategory", p.getMedicine().getCategory());
                } else {
                    details.put("medicineError", "Medicine is null");
                }
                return details;
            }).collect(Collectors.toList()));

            return ResponseEntity.ok(debug);

        } catch (Exception e) {
            debug.put("error", e.getMessage());
            debug.put("errorType", e.getClass().getSimpleName());
            return ResponseEntity.ok(debug);
        }
    }

    @PostMapping("/process-payment")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> processPayment(@RequestBody PaymentRequest paymentRequest) {
        Map<String, Object> response = new HashMap<>();

        try {
            if (paymentRequest.getPatientId() == null || paymentRequest.getPatientId().trim().isEmpty()) {
                response.put("success", false);
                response.put("message", "Patient ID is required");
                return ResponseEntity.badRequest().body(response);
            }

            if (paymentRequest.getPaymentMethod() == null || paymentRequest.getPaymentMethod().trim().isEmpty()) {
                response.put("success", false);
                response.put("message", "Payment method is required");
                return ResponseEntity.badRequest().body(response);
            }

            if (paymentRequest.getPrescriptionItems() == null || paymentRequest.getPrescriptionItems().isEmpty()) {
                response.put("success", false);
                response.put("message", "No prescription items found");
                return ResponseEntity.badRequest().body(response);
            }

            PaymentResult result = paymentService.processPaymentWithMembership(
                    paymentRequest.getPatientId(),
                    paymentRequest.getPaymentMethod(),
                    paymentRequest.getPosId(),
                    paymentRequest.getPointsUsed(),
                    paymentRequest.isAddMembership(),
                    paymentRequest.getPrescriptionItems()
            );

            if (result.isSuccess()) {
                response.put("success", true);
                response.put("receiptId", result.getReceiptId());
                response.put("pointsEarned", result.getPointsEarned());
                response.put("pointsUsed", paymentRequest.getPointsUsed());
                response.put("finalTotal", result.getFinalTotal());
                response.put("message", "Payment processed successfully");
            } else {
                response.put("success", false);
                response.put("message", result.getErrorMessage());
            }

        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Payment processing failed: " + e.getMessage());
        }

        return ResponseEntity.ok(response);
    }

    @GetMapping("/recent-transactions")
    @ResponseBody
    public ResponseEntity<?> getRecentTransactions(@RequestParam(defaultValue = "10") int limit) {
        try {
            List<Payment> recentPayments = paymentService.getRecentPayments(limit);
            List<TransactionDTO> transactionDTOs = recentPayments.stream()
                    .map(this::convertToTransactionDTO)
                    .collect(Collectors.toList());
            return ResponseEntity.ok(transactionDTOs);
        } catch (Exception e) {
            Map<String, Object> errorResponse = new HashMap<>();
            errorResponse.put("error", "Failed to fetch recent transactions");
            errorResponse.put("message", e.getMessage());
            return ResponseEntity.internalServerError().body(errorResponse);
        }
    }

    @GetMapping("/bill-details/{paymentId}")
    @ResponseBody
    public ResponseEntity<?> getBillDetails(@PathVariable Long paymentId) {
        try {
            Optional<Payment> paymentOpt = paymentService.findById(paymentId);
            if (paymentOpt.isEmpty()) {
                return ResponseEntity.notFound().build();
            }

            Payment payment = paymentOpt.get();
            BillDetailsDTO billDetails = convertToBillDetailsDTO(payment);
            return ResponseEntity.ok(billDetails);
        } catch (Exception e) {
            Map<String, Object> errorResponse = new HashMap<>();
            errorResponse.put("error", "Failed to fetch bill details");
            errorResponse.put("message", e.getMessage());
            return ResponseEntity.internalServerError().body(errorResponse);
        }
    }

    @DeleteMapping("/prescriptions/{prescriptionId}")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> deletePrescriptionItem(@PathVariable Long prescriptionId) {
        Map<String, Object> response = new HashMap<>();
        
        try {
            Optional<Prescription> prescriptionOpt = prescriptionService.getPrescriptionById(prescriptionId);
            if (prescriptionOpt.isEmpty()) {
                response.put("success", false);
                response.put("message", "Prescription not found");
                return ResponseEntity.notFound().build();
            }
            
            Prescription prescription = prescriptionOpt.get();
            
            if (!"PAYMENT_PENDING".equals(prescription.getStatus())) {
                response.put("success", false);
                response.put("message", "Only pending prescriptions can be deleted");
                return ResponseEntity.badRequest().body(response);
            }
            
            prescriptionService.deletePrescription(prescriptionId);
            
            response.put("success", true);
            response.put("message", "Prescription item deleted successfully");
            
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Error deleting prescription: " + e.getMessage());
        }
        
        return ResponseEntity.ok(response);
    }
    
    @PutMapping("/prescriptions/{prescriptionId}/quantity")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> updatePrescriptionQuantity(
            @PathVariable Long prescriptionId,
            @RequestParam int quantity) {
        Map<String, Object> response = new HashMap<>();
        
        try {
            if (quantity <= 0) {
                response.put("success", false);
                response.put("message", "Quantity must be greater than 0");
                return ResponseEntity.badRequest().body(response);
            }
            
            Optional<Prescription> prescriptionOpt = prescriptionService.getPrescriptionById(prescriptionId);
            if (prescriptionOpt.isEmpty()) {
                response.put("success", false);
                response.put("message", "Prescription not found");
                return ResponseEntity.notFound().build();
            }
            
            Prescription prescription = prescriptionOpt.get();
            
            if (!"PAYMENT_PENDING".equals(prescription.getStatus())) {
                response.put("success", false);
                response.put("message", "Only pending prescriptions can be updated");
                return ResponseEntity.badRequest().body(response);
            }
            
            if (prescription.getMedicine() != null && prescription.getMedicine().getQuantity() < quantity) {
                response.put("success", false);
                response.put("message", "Insufficient stock. Available: " + prescription.getMedicine().getQuantity());
                return ResponseEntity.badRequest().body(response);
            }
            
            prescription.setQty(quantity);
            prescriptionService.savePrescription(prescription);
            
            response.put("success", true);
            response.put("message", "Quantity updated successfully");
            response.put("newQuantity", quantity);
            response.put("newTotal", quantity * prescription.getMedicine().getPrice());
            
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Error updating quantity: " + e.getMessage());
        }
        
        return ResponseEntity.ok(response);
    }

    @DeleteMapping("/bills/delete/{paymentId}")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> deleteBill(@PathVariable Long paymentId) {
        Map<String, Object> response = new HashMap<>();
        
        try {
            Optional<Payment> paymentOpt = paymentService.findById(paymentId);
            if (paymentOpt.isEmpty()) {
                response.put("success", false);
                response.put("message", "Bill not found");
                return ResponseEntity.notFound().build();
            }
            
            Payment payment = paymentOpt.get();
            String patientName = payment.getPatient() != null ? payment.getPatient().getName() : "Unknown";
            double billAmount = payment.getTotal();
            
            paymentService.deleteBill(paymentId);
            
            response.put("success", true);
            response.put("message", "Bill for " + patientName + " (Rs. " + String.format("%.2f", billAmount) + ") deleted successfully.");
            
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Error deleting bill: " + e.getMessage());
        }
        
        return ResponseEntity.ok(response);
    }

    @GetMapping("/logout")
    public String logout(HttpServletRequest request, RedirectAttributes redirectAttributes) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        redirectAttributes.addFlashAttribute("success", "You have been logged out successfully");
        return "redirect:/login";
    }

    private TransactionDTO convertToTransactionDTO(Payment payment) {
        TransactionDTO dto = new TransactionDTO();
        dto.setId(payment.getId());
        dto.setPatientName(payment.getPatient().getName());
        dto.setPaymentMethod(payment.getPaymentMethod());
        dto.setTotal(payment.getTotal());
        dto.setPaymentDate(payment.getPaymentDate());
        dto.setPaymentStatus(payment.getPaymentStatus());
        dto.setPointsUsed(payment.getPointsUsed());
        dto.setPointsEarned(payment.getPointsEarned());
        return dto;
    }

    private BillDetailsDTO convertToBillDetailsDTO(Payment payment) {
        BillDetailsDTO dto = new BillDetailsDTO();
        dto.setId(payment.getId());
        dto.setPatientName(payment.getPatient().getName());
        dto.setPatientPhone(payment.getPatient().getPhoneNumber());
        dto.setPaymentMethod(payment.getPaymentMethod());
        dto.setPosId(payment.getPosId());
        dto.setPaymentDate(payment.getPaymentDate());
        dto.setPaymentStatus(payment.getPaymentStatus());
        dto.setOriginalTotal(payment.getOriginalTotal());
        dto.setMembershipFee(payment.getMembershipFee());
        dto.setPointsUsed(payment.getPointsUsed());
        dto.setPointsDiscount(payment.getPointsDiscount());
        dto.setPointsEarned(payment.getPointsEarned());
        dto.setTotal(payment.getTotal());
        dto.setReceiptId("RCP-" + payment.getId() + "-" + payment.getPaymentDate().toEpochSecond(java.time.ZoneOffset.UTC));
        return dto;
    }

    public static class TransactionDTO {
        private Long id;
        private String patientName;
        private String paymentMethod;
        private Double total;
        private LocalDateTime paymentDate;
        private String paymentStatus;
        private Integer pointsUsed;
        private Integer pointsEarned;

        // Getters and setters
        public Long getId() { return id; }
        public void setId(Long id) { this.id = id; }

        public String getPatientName() { return patientName; }
        public void setPatientName(String patientName) { this.patientName = patientName; }

        public String getPaymentMethod() { return paymentMethod; }
        public void setPaymentMethod(String paymentMethod) { this.paymentMethod = paymentMethod; }

        public Double getTotal() { return total; }
        public void setTotal(Double total) { this.total = total; }

        public LocalDateTime getPaymentDate() { return paymentDate; }
        public void setPaymentDate(LocalDateTime paymentDate) { this.paymentDate = paymentDate; }

        public String getPaymentStatus() { return paymentStatus; }
        public void setPaymentStatus(String paymentStatus) { this.paymentStatus = paymentStatus; }

        public Integer getPointsUsed() { return pointsUsed; }
        public void setPointsUsed(Integer pointsUsed) { this.pointsUsed = pointsUsed; }

        public Integer getPointsEarned() { return pointsEarned; }
        public void setPointsEarned(Integer pointsEarned) { this.pointsEarned = pointsEarned; }
    }

    public static class BillDetailsDTO {
        private Long id;
        private String patientName;
        private String patientPhone;
        private String paymentMethod;
        private String posId;
        private LocalDateTime paymentDate;
        private String paymentStatus;
        private Double originalTotal;
        private Double membershipFee;
        private Integer pointsUsed;
        private Double pointsDiscount;
        private Integer pointsEarned;
        private Double total;
        private String receiptId;

        // Getters and setters
        public Long getId() { return id; }
        public void setId(Long id) { this.id = id; }

        public String getPatientName() { return patientName; }
        public void setPatientName(String patientName) { this.patientName = patientName; }

        public String getPatientPhone() { return patientPhone; }
        public void setPatientPhone(String patientPhone) { this.patientPhone = patientPhone; }

        public String getPaymentMethod() { return paymentMethod; }
        public void setPaymentMethod(String paymentMethod) { this.paymentMethod = paymentMethod; }

        public String getPosId() { return posId; }
        public void setPosId(String posId) { this.posId = posId; }

        public LocalDateTime getPaymentDate() { return paymentDate; }
        public void setPaymentDate(LocalDateTime paymentDate) { this.paymentDate = paymentDate; }

        public String getPaymentStatus() { return paymentStatus; }
        public void setPaymentStatus(String paymentStatus) { this.paymentStatus = paymentStatus; }

        public Double getOriginalTotal() { return originalTotal; }
        public void setOriginalTotal(Double originalTotal) { this.originalTotal = originalTotal; }

        public Double getMembershipFee() { return membershipFee; }
        public void setMembershipFee(Double membershipFee) { this.membershipFee = membershipFee; }

        public Integer getPointsUsed() { return pointsUsed; }
        public void setPointsUsed(Integer pointsUsed) { this.pointsUsed = pointsUsed; }

        public Double getPointsDiscount() { return pointsDiscount; }
        public void setPointsDiscount(Double pointsDiscount) { this.pointsDiscount = pointsDiscount; }

        public Integer getPointsEarned() { return pointsEarned; }
        public void setPointsEarned(Integer pointsEarned) { this.pointsEarned = pointsEarned; }

        public Double getTotal() { return total; }
        public void setTotal(Double total) { this.total = total; }

        public String getReceiptId() { return receiptId; }
        public void setReceiptId(String receiptId) { this.receiptId = receiptId; }
    }

    public static class PrescriptionDTO {
        private Long id;
        private Integer qty;
        private String status;
        private MedicineDTO medicine;

        // Getters and setters
        public Long getId() { return id; }
        public void setId(Long id) { this.id = id; }

        public Integer getQty() { return qty; }
        public void setQty(Integer qty) { this.qty = qty; }

        public String getStatus() { return status; }
        public void setStatus(String status) { this.status = status; }

        public MedicineDTO getMedicine() { return medicine; }
        public void setMedicine(MedicineDTO medicine) { this.medicine = medicine; }
    }

    public static class MedicineDTO {
        private Long id;
        private String name;
        private double price;
        private String type;
        private String company;
        private String category;

        // Getters and setters
        public Long getId() { return id; }
        public void setId(Long id) { this.id = id; }

        public String getName() { return name; }
        public void setName(String name) { this.name = name; }

        public double getPrice() { return price; }
        public void setPrice(double price) { this.price = price; }

        public String getType() { return type; }
        public void setType(String type) { this.type = type; }

        public String getCompany() { return company; }
        public void setCompany(String company) { this.company = company; }

        public String getCategory() { return category; }
        public void setCategory(String category) { this.category = category; }
    }

    public static class PaymentRequest {
        private String patientId;
        private String paymentMethod;
        private String posId;
        private int pointsUsed;
        private boolean addMembership;
        private double subtotal;
        private double membershipFee;
        private double pointsDiscount;
        private double finalTotal;
        private List<PrescriptionItemRequest> prescriptionItems;

        // Getters and setters
        public String getPatientId() { return patientId; }
        public void setPatientId(String patientId) { this.patientId = patientId; }

        public String getPaymentMethod() { return paymentMethod; }
        public void setPaymentMethod(String paymentMethod) { this.paymentMethod = paymentMethod; }

        public String getPosId() { return posId; }
        public void setPosId(String posId) { this.posId = posId; }

        public int getPointsUsed() { return pointsUsed; }
        public void setPointsUsed(int pointsUsed) { this.pointsUsed = pointsUsed; }

        public boolean isAddMembership() { return addMembership; }
        public void setAddMembership(boolean addMembership) { this.addMembership = addMembership; }

        public double getSubtotal() { return subtotal; }
        public void setSubtotal(double subtotal) { this.subtotal = subtotal; }

        public double getMembershipFee() { return membershipFee; }
        public void setMembershipFee(double membershipFee) { this.membershipFee = membershipFee; }

        public double getPointsDiscount() { return pointsDiscount; }
        public void setPointsDiscount(double pointsDiscount) { this.pointsDiscount = pointsDiscount; }

        public double getFinalTotal() { return finalTotal; }
        public void setFinalTotal(double finalTotal) { this.finalTotal = finalTotal; }

        public List<PrescriptionItemRequest> getPrescriptionItems() { return prescriptionItems; }
        public void setPrescriptionItems(List<PrescriptionItemRequest> prescriptionItems) {
            this.prescriptionItems = prescriptionItems;
        }
    }

    public static class PrescriptionItemRequest {
        private Long prescriptionId;
        private Long medicineId;
        private int quantity;
        private double price;

        // Getters and setters
        public Long getPrescriptionId() { return prescriptionId; }
        public void setPrescriptionId(Long prescriptionId) { this.prescriptionId = prescriptionId; }

        public Long getMedicineId() { return medicineId; }
        public void setMedicineId(Long medicineId) { this.medicineId = medicineId; }

        public int getQuantity() { return quantity; }
        public void setQuantity(int quantity) { this.quantity = quantity; }

        public double getPrice() { return price; }
        public void setPrice(double price) { this.price = price; }
    }

    public static class PaymentResult {
        private boolean success;
        private String receiptId;
        private int pointsEarned;
        private double finalTotal;
        private String errorMessage;

        public PaymentResult(boolean success) {
            this.success = success;
        }

        // Getters and setters
        public boolean isSuccess() { return success; }
        public void setSuccess(boolean success) { this.success = success; }

        public String getReceiptId() { return receiptId; }
        public void setReceiptId(String receiptId) { this.receiptId = receiptId; }

        public int getPointsEarned() { return pointsEarned; }
        public void setPointsEarned(int pointsEarned) { this.pointsEarned = pointsEarned; }

        public double getFinalTotal() { return finalTotal; }
        public void setFinalTotal(double finalTotal) { this.finalTotal = finalTotal; }

        public String getErrorMessage() { return errorMessage; }
        public void setErrorMessage(String errorMessage) { this.errorMessage = errorMessage; }
    }
}
