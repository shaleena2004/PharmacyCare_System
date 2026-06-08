package com.example.PharmacyManagement.controller;

import com.example.PharmacyManagement.model.Payment;
import com.example.PharmacyManagement.model.User;
import com.example.PharmacyManagement.repository.PaymentRepository;
import com.example.PharmacyManagement.service.AdminService;
import com.example.PharmacyManagement.service.PaymentService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDateTime;
import java.util.*;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private AdminService adminService;

    @Autowired
    private PaymentRepository paymentRepository;

    @Autowired
    private PaymentService paymentService;

    @GetMapping("/dashboard")
    public String adminDashboard(Model model) {
        model.addAttribute("totalUsers",  adminService.getTotalUsersCount());
        model.addAttribute("activeUsers", adminService.getActiveUsersCount());
        model.addAttribute("totalPharmacists", adminService.getUserCountByRole("pharmacist"));
        model.addAttribute("totalCashiers",    adminService.getUserCountByRole("cashier"));
        model.addAttribute("totalInventory",   adminService.getUserCountByRole("inventory"));
        return "admin-dashboard";
    }

    @GetMapping("/add-user")
    public String addUserForm(Model model) {
        model.addAttribute("user", new User());
        return "add-user";
    }

    @PostMapping("/add-user")
    public String addUser(@ModelAttribute User user, RedirectAttributes redirect) {
        if (adminService.existsByUsername(user.getUsername())) {
            redirect.addFlashAttribute("error", "Username already exists!");
            return "redirect:/admin/add-user";
        }
        if (adminService.existsByEmail(user.getEmail())) {
            redirect.addFlashAttribute("error", "Email already exists!");
            return "redirect:/admin/add-user";
        }
        adminService.save(user);
        redirect.addFlashAttribute("success",
                "User '" + user.getUsername() + "' created successfully!");
        return "redirect:/admin/add-user";
    }

    @GetMapping("/users")
    public String listUsers(Model model,
                            @ModelAttribute("success") String success,
                            @ModelAttribute("error")   String error) {
        model.addAttribute("users", adminService.findAll());
        model.addAttribute("success", success);
        model.addAttribute("error",   error);
        return "user-management";
    }

    @GetMapping("/edit-user/{id}")
    public String editUserForm(@PathVariable Long id, Model model, RedirectAttributes redirect) {
        User user = adminService.findById(id);
        if (user == null) {
            redirect.addFlashAttribute("error", "User not found!");
            return "redirect:/admin/users";
        }
        model.addAttribute("user", user);
        return "update-user";
    }

    @PostMapping("/update-user")
    public String updateUser(@ModelAttribute User user, RedirectAttributes redirect) {
        User existing = adminService.findById(user.getId());
        if (existing == null) {
            redirect.addFlashAttribute("error", "User not found!");
            return "redirect:/admin/users";
        }
        
        // Update only the fields from the form, preserve the rest
        existing.setFirstName(user.getFirstName());
        existing.setLastName(user.getLastName());
        existing.setUsername(user.getUsername());
        existing.setEmail(user.getEmail());
        existing.setRole(user.getRole());
        existing.setActive(user.getIsActive());
        
        // Update additional profile fields
        existing.setAge(user.getAge());
        existing.setGender(user.getGender());
        existing.setPhone(user.getPhone());
        existing.setAddress(user.getAddress());
        
        // Preserve password if not provided
        if (user.getPassword() != null && !user.getPassword().isBlank()) {
            existing.setPassword(user.getPassword());
        }
        
        // Preserve system fields: createdAt, lastLogin
        // These are already in the existing object and won't be changed
        
        adminService.save(existing);
        redirect.addFlashAttribute("success",
                "User '" + existing.getUsername() + "' updated successfully!");
        return "redirect:/admin/users";
    }

    @PostMapping("/delete-user/{id}")
    public String deleteUser(@PathVariable Long id,
                             RedirectAttributes redirect,
                             HttpSession session) {
        User user = adminService.findById(id);
        if (user == null) {
            redirect.addFlashAttribute("error", "User not found!");
            return "redirect:/admin/users";
        }
        String current = (String) session.getAttribute("username");
        if (user.getUsername().equals(current)) {
            redirect.addFlashAttribute("error", "You cannot delete your own account!");
            return "redirect:/admin/users";
        }
        adminService.deleteById(id);
        redirect.addFlashAttribute("success",
                "User '" + user.getUsername() + "' deleted successfully!");
        return "redirect:/admin/users";
    }

    @PostMapping("/toggle-status/{id}")
    public String toggleUserStatus(@PathVariable Long id, RedirectAttributes redirect) {
        User user = adminService.findById(id);
        if (user == null) {
            redirect.addFlashAttribute("error", "User not found!");
            return "redirect:/admin/users";
        }
        boolean newStatus = !user.isActive();
        adminService.updateUserStatus(id, newStatus);
        redirect.addFlashAttribute("success",
                "User '" + user.getUsername() + "' " + (newStatus ? "activated" : "deactivated") + " successfully!");
        return "redirect:/admin/users";
    }

    @GetMapping("/bills")
    public String billManagement(Model model) {
        try {
            // Get all payments/bills
            List<Payment> allPayments = paymentRepository.findAll();
            
            // Sort by payment date (most recent first), handle null dates
            allPayments.sort((p1, p2) -> {
                LocalDateTime date1 = p1.getPaymentDate();
                LocalDateTime date2 = p2.getPaymentDate();
                
                // Handle null dates - put them at the end
                if (date1 == null && date2 == null) return 0;
                if (date1 == null) return 1;
                if (date2 == null) return -1;
                
                // Compare dates (most recent first)
                return date2.compareTo(date1);
            });
            
            model.addAttribute("payments", allPayments);
            model.addAttribute("totalBills", allPayments.size());
            
            // Calculate statistics
            double totalRevenue = allPayments.stream()
                    .filter(payment -> payment.getTotal() != null)
                    .mapToDouble(Payment::getTotal)
                    .sum();
            model.addAttribute("totalRevenue", totalRevenue);
            
        } catch (Exception e) {
            System.err.println("Error loading bills: " + e.getMessage());
            e.printStackTrace();
            model.addAttribute("error", "Error loading bills: " + e.getMessage());
            model.addAttribute("payments", List.of());
            model.addAttribute("totalBills", 0);
            model.addAttribute("totalRevenue", 0.0);
        }
        
        return "admin-bill-management";
    }

    @GetMapping("/bills/details/{paymentId}")
    @ResponseBody
    public ResponseEntity<?> getBillDetails(@PathVariable Long paymentId) {
        try {
            Optional<Payment> paymentOpt = paymentRepository.findById(paymentId);
            if (paymentOpt.isEmpty()) {
                return ResponseEntity.notFound().build();
            }

            Payment payment = paymentOpt.get();
            Map<String, Object> billDetails = new HashMap<>();
            billDetails.put("id", payment.getId());
            billDetails.put("patientName", payment.getPatient() != null ? payment.getPatient().getName() : "Unknown");
            billDetails.put("patientPhone", payment.getPatient() != null ? payment.getPatient().getPhoneNumber() : "N/A");
            billDetails.put("paymentMethod", payment.getPaymentMethod());
            billDetails.put("paymentDate", payment.getPaymentDate());
            billDetails.put("paymentStatus", payment.getPaymentStatus());
            billDetails.put("originalTotal", payment.getOriginalTotal());
            billDetails.put("membershipFee", payment.getMembershipFee() != null ? payment.getMembershipFee() : 0.0);
            billDetails.put("pointsUsed", payment.getPointsUsed() != null ? payment.getPointsUsed() : 0);
            billDetails.put("pointsDiscount", payment.getPointsDiscount() != null ? payment.getPointsDiscount() : 0.0);
            billDetails.put("pointsEarned", payment.getPointsEarned() != null ? payment.getPointsEarned() : 0);
            billDetails.put("total", payment.getTotal());
            billDetails.put("receiptId", "RCP-" + payment.getId() + "-" + payment.getPaymentDate().toEpochSecond(java.time.ZoneOffset.UTC));
            return ResponseEntity.ok(billDetails);
        } catch (Exception e) {
            System.err.println("Error fetching bill details: " + e.getMessage());
            e.printStackTrace();
            Map<String, Object> errorResponse = new HashMap<>();
            errorResponse.put("error", "Failed to fetch bill details");
            errorResponse.put("message", e.getMessage());
            return ResponseEntity.internalServerError().body(errorResponse);
        }
    }

    @DeleteMapping("/bills/delete/{paymentId}")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> deleteBill(@PathVariable Long paymentId) {
        Map<String, Object> response = new HashMap<>();
        
        try {
            Optional<Payment> paymentOpt = paymentRepository.findById(paymentId);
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
}