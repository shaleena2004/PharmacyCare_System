package com.example.PharmacyManagement.model;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "category_management")
@JsonIgnoreProperties({"hibernateLazyInitializer", "handler"})
public class CategoryManagement {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, unique = true)
    private String categoryName;

    @Column(columnDefinition = "TEXT")
    private String description;

    @Column(nullable = false)
    private String disease;

    @Column(nullable = false)
    private String medicineType;

    @Column(name = "created_date")
    private LocalDateTime createdDate;

    @Column(name = "updated_date")
    private LocalDateTime updatedDate;

    @Column(name = "is_active")
    private Boolean isActive = true;

    /* Constructors */
    public CategoryManagement() {
        this.createdDate = LocalDateTime.now();
        this.updatedDate = LocalDateTime.now();
    }

    public CategoryManagement(String categoryName, String description, String disease, String medicineType) {
        this();
        this.categoryName = categoryName;
        this.description = description;
        this.disease = disease;
        this.medicineType = medicineType;
    }

    /* Getters and Setters */
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getCategoryName() {
        return categoryName;
    }

    public void setCategoryName(String categoryName) {
        this.categoryName = categoryName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getDisease() {
        return disease;
    }

    public void setDisease(String disease) {
        this.disease = disease;
    }

    public String getMedicineType() {
        return medicineType;
    }

    public void setMedicineType(String medicineType) {
        this.medicineType = medicineType;
    }

    public LocalDateTime getCreatedDate() {
        return createdDate;
    }

    public void setCreatedDate(LocalDateTime createdDate) {
        this.createdDate = createdDate;
    }

    public LocalDateTime getUpdatedDate() {
        return updatedDate;
    }

    public void setUpdatedDate(LocalDateTime updatedDate) {
        this.updatedDate = updatedDate;
    }

    public Boolean getIsActive() {
        return isActive != null ? isActive : true;
    }

    public void setIsActive(Boolean isActive) {
        this.isActive = isActive;
    }

    /* Utility Methods */
    public boolean isActive() {
        return getIsActive();
    }

    public void activate() {
        this.isActive = true;
        this.updatedDate = LocalDateTime.now();
    }

    public void deactivate() {
        this.isActive = false;
        this.updatedDate = LocalDateTime.now();
    }

    public String getFormattedCreatedDate() {
        return createdDate != null ? createdDate.toString() : "N/A";
    }

    public String getFormattedUpdatedDate() {
        return updatedDate != null ? updatedDate.toString() : "N/A";
    }

    @Override
    public String toString() {
        return "CategoryManagement{" +
                "id=" + id +
                ", categoryName='" + categoryName + '\'' +
                ", disease='" + disease + '\'' +
                ", medicineType='" + medicineType + '\'' +
                ", isActive=" + getIsActive() +
                '}';
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        CategoryManagement that = (CategoryManagement) o;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
