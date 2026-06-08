package com.example.PharmacyManagement.service;

import com.example.PharmacyManagement.model.Prescription;
import com.example.PharmacyManagement.repository.PrescriptionRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
public class PrescriptionService {

    private final PrescriptionRepository prescriptionRepository;

    @Autowired
    public PrescriptionService(PrescriptionRepository prescriptionRepository) {
        this.prescriptionRepository = prescriptionRepository;
    }

    // Get all prescriptions
    public List<Prescription> getAllPrescriptions() {
        return prescriptionRepository.findAllByOrderByIdDesc();
    }

    // Get prescription by ID
    public Optional<Prescription> getPrescriptionById(Long id) {
        return prescriptionRepository.findById(id);
    }

    public List<Prescription> getPendingPrescriptionsByPatient(String patientUserId) {
        return prescriptionRepository.findByPatientUserIdAndStatusWithMedicine(patientUserId, "PAYMENT_PENDING");
    }

    // Get all prescriptions for a specific patient
    public List<Prescription> getPrescriptionsByPatient(String patientUserId) {
        return prescriptionRepository.findByPatientUserIdWithMedicine(patientUserId);
    }

    // Save prescription
    @Transactional
    public Prescription savePrescription(Prescription prescription) {
        return prescriptionRepository.save(prescription);
    }

    @Transactional
    public void updatePrescriptionStatus(Long prescriptionId, String status) {
        Optional<Prescription> prescriptionOpt = prescriptionRepository.findById(prescriptionId);
        if (prescriptionOpt.isPresent()) {
            Prescription prescription = prescriptionOpt.get();
            prescription.setStatus(status);
            prescriptionRepository.save(prescription);
        }
    }

    @Transactional
    public void markPrescriptionsAsCompleted(List<Long> prescriptionIds) {
        for (Long id : prescriptionIds) {
            updatePrescriptionStatus(id, "COMPLETED");
        }
    }

    // Delete prescription
    @Transactional
    public void deletePrescription(Long id) {
        prescriptionRepository.deleteById(id);
    }

    // Delete all prescriptions by prescriptionGroupId
    @Transactional
    public int deletePrescriptionsByGroupId(String prescriptionGroupId) {
        List<Prescription> prescriptions = prescriptionRepository.findByPrescriptionGroupId(prescriptionGroupId);
        int count = prescriptions.size();
        prescriptionRepository.deleteAll(prescriptions);
        return count;
    }

    // Get prescriptions by status
    public List<Prescription> getPrescriptionsByStatus(String status) {
        return prescriptionRepository.findByStatus(status);
    }

    // Get pending prescriptions (payment pending)
    public List<Prescription> getPendingPrescriptions() {
        return prescriptionRepository.findByStatus("PAYMENT_PENDING");
    }

    // Get completed prescriptions
    public List<Prescription> getCompletedPrescriptions() {
        return prescriptionRepository.findByStatus("COMPLETED");
    }

    // Get prescriptions with medicine details (for better performance)
    public List<Prescription> getPendingPrescriptionsWithDetails() {
        return prescriptionRepository.findPendingPrescriptionsWithDetails();
    }

    @Transactional
    public void updateMultiplePrescriptionsStatus(List<Long> prescriptionIds, String status) {
        List<Prescription> prescriptions = prescriptionRepository.findByIdIn(prescriptionIds);
        prescriptions.forEach(prescription -> prescription.setStatus(status));
        prescriptionRepository.saveAll(prescriptions);
    }

    // Get prescriptions count by status
    public long countPrescriptionsByStatus(String status) {
        return prescriptionRepository.countByStatus(status);
    }

    // Get prescriptions count by patient
    public long countPrescriptionsByPatient(String patientUserId) {
        return prescriptionRepository.countByPatientUserId(patientUserId);
    }

    // Find prescriptions by patient user ID (basic query without medicine fetch)
    public List<Prescription> findByPatientUserId(String patientUserId) {
        return prescriptionRepository.findByPatientUserId(patientUserId);
    }

    // Find prescriptions by patient user ID and status (basic query)
    public List<Prescription> findByPatientUserIdAndStatus(String patientUserId, String status) {
        return prescriptionRepository.findByPatientUserIdAndStatus(patientUserId, status);
    }

    // Create a new prescription
    @Transactional
    public Prescription createPrescription(Prescription prescription) {
        prescription.setStatus("PAYMENT_PENDING"); // Set default status
        return prescriptionRepository.save(prescription);
    }

    // Get prescription statistics
    public long getTotalPrescriptions() {
        return prescriptionRepository.count();
    }

    public long getPendingCount() {
        return countPrescriptionsByStatus("PAYMENT_PENDING");
    }

    public long getCompletedCount() {
        return countPrescriptionsByStatus("COMPLETED");
    }
}
