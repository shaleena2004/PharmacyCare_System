# 🎯 TEAM SEPARATION GUIDE
## Loyalty Team vs Payment/Cashier Team

---

## 📊 OVERVIEW

The codebase has been **refactored** to separate **Loyalty Management** and **Payment/Cashier** functionalities into different modules, allowing **two team members to work independently** without conflicts.

---

## 🏗️ NEW ARCHITECTURE

```
┌─────────────────────────────────────────────────────────────────┐
│                     PHARMACY MANAGEMENT SYSTEM                   │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│  ┌────────────────────────┐      ┌────────────────────────┐    │
│  │   LOYALTY TEAM ZONE    │      │  PAYMENT TEAM ZONE     │    │
│  │  (Membership & Points) │      │  (Bills & Checkout)    │    │
│  └────────────────────────┘      └────────────────────────┘    │
│           │                                  │                   │
│           ├─ LoyaltyService.java             ├─ PaymentService.java
│           ├─ LoyaltyController.java          ├─ PaymentController.java
│           ├─ Patient.java (points methods)   ├─ Payment.java
│           └─ PointsTransaction.java          └─ PaymentProcessor.java
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

---

## 👥 TEAM 1: LOYALTY MANAGEMENT TEAM

### 📁 **Your Files (Work Here)**

#### **Service Layer:**
- ✅ `src/main/java/com/example/PharmacyManagement/service/LoyaltyService.java`
  - **NEW FILE** - All loyalty business logic
  - Membership enrollment/removal
  - Points earning calculation
  - Points redemption validation
  - Points transaction recording

#### **Controller Layer:**
- ✅ `src/main/java/com/example/PharmacyManagement/controller/LoyaltyController.java`
  - **NEW FILE** - Loyalty admin endpoints
  - View loyalty members
  - Manually add/deduct points
  - View points history
  - Loyalty statistics

- 🔀 `src/main/java/com/example/PharmacyManagement/controller/AdminController.java`
  - **UPDATED** - Now uses LoyaltyService
  - Lines 180-213: Loyalty member management
  - Lines 218-244: Guest customer management

#### **Model Layer:**
- ✅ `src/main/java/com/example/PharmacyManagement/model/Patient.java`
  - Lines 117-142: Points utility methods
  - `addPoints()`, `redeemPoints()`, `upgradeToPremium()`

- ✅ `src/main/java/com/example/PharmacyManagement/model/PointsTransaction.java`
  - Full file: Points transaction entity

- ✅ `src/main/java/com/example/PharmacyManagement/model/MembershipTransaction.java`
  - Full file: Membership fee tracking (currently unused)

#### **Repository Layer:**
- ✅ `src/main/java/com/example/PharmacyManagement/repository/PointsTransactionRepository.java`
  - Full file: Points data access

---

### 🎯 **Your Responsibilities:**

1. **Membership Management**
   - Upgrade customers to premium
   - Downgrade premium to guest (keep data)
   - Track membership dates
   - Manage guest customers

2. **Points System**
   - Calculate points earned (10% of bills > Rs. 500)
   - Validate points redemption (keep 50-point minimum)
   - Record points transactions (earned/redeemed)

3. **Loyalty Configuration**
   - Membership fee: Rs. 500
   - Minimum balance: 50 points
   - Earning rate: 10%
   - Redemption rate: 1:1

4. **Customer Management & Admin Features**
   - View all loyalty members & guests
   - View points history
   - Delete loyalty members (complete removal)
   - Delete guest customers (complete removal)
   - View loyalty program configuration

---

### 🔧 **Key Methods in LoyaltyService:**

```java
// Membership Operations
public boolean upgradeToPremium(Patient patient)
public void removePremiumMembership(String userId)
public boolean isPremiumMember(String userId)

// Points Calculation
public int calculatePointsEarned(Patient patient, double billAmount)
public PointsRedemptionResult validatePointsRedemption(Patient, int points, double bill)

// Points Transactions
public void awardPoints(Patient patient, int points, Long paymentId)
public void redeemPoints(Patient patient, int points, Long paymentId)

// Query & Stats
public int getPointsBalance(String userId)
public List<PointsTransaction> getPointsHistory(String userId)
public List<Patient> getAllPremiumMembers()
public long getPremiumMembersCount()

```

---

### 🌐 **Your API Endpoints (LoyaltyController):**

**Main Routes:**
```
GET    /admin/loyalty/members                    - View all loyalty members
GET    /admin/loyalty/guests                     - View all guest customers
GET    /admin/loyalty/config                     - Get loyalty configuration
```

**Member Operations:**
```
POST   /admin/loyalty/members/{userId}/downgrade - Downgrade to guest (keep data)
POST   /admin/loyalty/members/{userId}/delete    - Delete member (remove completely)
GET    /admin/loyalty/members/{userId}/points    - Get points balance (AJAX)
GET    /admin/loyalty/members/{userId}/history   - Get points history (AJAX)
```

**Guest Operations:**
```
POST   /admin/loyalty/guests/{userId}/delete     - Delete guest (remove completely)
```

---

### 📋 **Example Usage:**

```java
@Autowired
private LoyaltyService loyaltyService;

// Calculate points for a bill
Patient customer = getCustomer();
double billAmount = 650.0;
int pointsEarned = loyaltyService.calculatePointsEarned(customer, billAmount);
// Result: 65 points (10% of 650)

// Validate points redemption
int pointsToUse = 100;
LoyaltyService.PointsRedemptionResult result = 
    loyaltyService.validatePointsRedemption(customer, pointsToUse, billAmount);

if (result.isValid()) {
    int adjustedPoints = result.getAdjustedPoints();
    double discount = result.getDiscountAmount();
    // Use the discount
}
```

---

## 💳 TEAM 2: PAYMENT/CASHIER TEAM

### 📁 **Your Files (Work Here)**

#### **Service Layer:**
- ✅ `src/main/java/com/example/PharmacyManagement/service/PaymentService.java`
  - **REFACTORED** - Focused on payment processing only
  - Bill calculation
  - Payment method processing
  - Transaction recording
  - Prescription status updates
  - **Delegates loyalty operations to LoyaltyService**

#### **Controller Layer:**
- ✅ `src/main/java/com/example/PharmacyManagement/controller/PaymentController.java`
  - Full file: Cashier dashboard & payment processing
  - Customer search
  - Prescription cart management
  - Payment processing endpoint
  - Bill details & history

#### **Model Layer:**
- ✅ `src/main/java/com/example/PharmacyManagement/model/Payment.java`
  - Full file: Payment entity with loyalty fields

#### **Strategy Pattern:**
- ✅ `src/main/java/com/example/PharmacyManagement/strategy/PaymentProcessor.java`
- ✅ `src/main/java/com/example/PharmacyManagement/strategy/PaymentStrategy.java`
- ✅ `src/main/java/com/example/PharmacyManagement/strategy/CashPaymentStrategy.java`
- ✅ `src/main/java/com/example/PharmacyManagement/strategy/CardPaymentStrategy.java`
- ✅ `src/main/java/com/example/PharmacyManagement/strategy/PointsPaymentStrategy.java`

#### **Repository Layer:**
- ✅ `src/main/java/com/example/PharmacyManagement/repository/PaymentRepository.java`
  - Full file: Payment data access

---

### 🎯 **Your Responsibilities:**

1. **Payment Processing**
   - Calculate bill totals
   - Process multiple payment methods (Cash, Card, Points)
   - Generate receipts
   - Record transactions

2. **Cashier Operations**
   - Customer search
   - Add items to cart
   - Apply discounts (from loyalty points)
   - Update prescription status

3. **Bill Management**
   - View payment history
   - Display bill details
   - Delete/void transactions
   - Filter by customer/date

4. **Integration with Loyalty**
   - Call LoyaltyService for membership enrollment
   - Call LoyaltyService for points validation
   - Call LoyaltyService for points recording

---

### 🔧 **Key Methods in PaymentService:**

```java
// Main Payment Processing
public PaymentResult processPaymentWithMembership(
    String patientId,
    String paymentMethod,
    String posId,
    int pointsUsed,
    boolean addMembership,
    List<PrescriptionItemRequest> prescriptionItems
)

// Payment Queries
public List<Payment> searchByUserId(String userId)
public List<Payment> searchByPatientName(String name)
public List<Payment> getRecentPayments(int limit)
public Optional<Payment> findById(Long id)

// Bill Management
public void deleteBill(Long billId)
```

---

### 🌐 **Your API Endpoints (PaymentController):**

```
GET    /cashier/dashboard                  - Cashier main page
GET    /cashier/search                     - Search customers
GET    /cashier/prescriptions/{patientId}  - Get customer prescriptions
POST   /cashier/process-payment            - Process payment transaction
GET    /cashier/recent-transactions        - View recent transactions
GET    /cashier/bill-details/{paymentId}   - Get bill details
DELETE /cashier/prescriptions/{prescriptionId} - Remove prescription item
PUT    /cashier/prescriptions/{prescriptionId}/quantity - Update quantity
DELETE /cashier/bills/delete/{paymentId}   - Delete bill
```

---

### 📋 **How You Use LoyaltyService:**

```java
@Autowired
private LoyaltyService loyaltyService;

// Step 1: Handle membership enrollment
if (addMembership && !patient.isPremiumMember()) {
    membershipFee = loyaltyService.getMembershipFee();
    loyaltyService.upgradeToPremium(patient);
}

// Step 2: Validate points redemption
if (pointsUsed > 0) {
    LoyaltyService.PointsRedemptionResult validation = 
        loyaltyService.validatePointsRedemption(patient, pointsUsed, billAmount);
    
    if (!validation.isValid()) {
        return error(validation.getErrorMessage());
    }
    
    adjustedPoints = validation.getAdjustedPoints();
    discount = validation.getDiscountAmount();
}

// Step 3: Calculate points earned
int pointsEarned = loyaltyService.calculatePointsEarned(patient, finalTotal);

// Step 4: Record points transactions (after payment saved)
if (adjustedPoints > 0) {
    loyaltyService.redeemPoints(patient, adjustedPoints, payment.getId());
}
if (pointsEarned > 0) {
    loyaltyService.awardPoints(patient, pointsEarned, payment.getId());
}
```

---

## 🔄 COLLABORATION POINTS

### **Shared Entities (Both Teams Read):**
- `Patient.java` - Customer information
- `Payment.java` - Transaction records
- `PointsTransaction.java` - Points history

### **Communication Flow:**
```
┌──────────────────┐         ┌──────────────────┐
│  PaymentService  │ ─────>  │  LoyaltyService  │
│ (Cashier Team)   │         │ (Loyalty Team)   │
└──────────────────┘         └──────────────────┘
       │                              │
       │  1. Get membership fee       │
       │  2. Validate points          │
       │  3. Calculate earned points  │
       │  4. Record transactions      │
       │                              │
       └──────────────────────────────┘
```

---

## 🚨 IMPORTANT RULES

### ✅ **DO:**
1. **Loyalty Team:**
   - Modify LoyaltyService.java
   - Modify LoyaltyController.java
   - Update loyalty configuration values
   - Add new loyalty features

2. **Payment Team:**
   - Modify PaymentService.java
   - Modify PaymentController.java
   - Update payment methods
   - Add new payment features

3. **Both Teams:**
   - Communicate about shared entity changes
   - Update this guide when adding features
   - Test your changes independently

### ❌ **DON'T:**
1. **Loyalty Team:**
   - Don't modify PaymentService.java
   - Don't modify PaymentController.java
   - Don't change payment processing logic

2. **Payment Team:**
   - Don't modify LoyaltyService.java directly
   - Don't implement loyalty logic in PaymentService
   - Always delegate to LoyaltyService

---

## 🧪 TESTING CHECKLIST

### **Loyalty Team Tests:**
- [ ] Premium membership enrollment works
- [ ] Points calculation is correct (10% of bill)
- [ ] Points redemption validates properly
- [ ] 50-point minimum reserve enforced
- [ ] Points transactions are recorded
- [ ] Manual points adjustment works
- [ ] Loyalty stats display correctly

### **Payment Team Tests:**
- [ ] Bill calculation is correct
- [ ] Cash payment works
- [ ] Card payment works
- [ ] Points payment works
- [ ] Membership fee added correctly
- [ ] Points discount applied properly
- [ ] Receipt generation works
- [ ] Transaction history displays

### **Integration Tests:**
- [ ] Customer enrolls in loyalty during checkout
- [ ] Points are redeemed and earned in same transaction
- [ ] Bill with membership fee calculates correctly
- [ ] Points balance updates after payment
- [ ] Admin can view loyalty member details

---

## 📞 SUPPORT

### **Questions About:**

**Loyalty Logic:**
- Contact: Loyalty Team Lead
- File: LoyaltyService.java
- Methods: Points calculation, redemption validation

**Payment Processing:**
- Contact: Payment Team Lead
- File: PaymentService.java
- Methods: Bill calculation, payment methods

**Integration Issues:**
- Review: TEAM_SEPARATION_GUIDE.md
- Check: Method signatures in LoyaltyService
- Debug: Look at console logs (System.out.println)

---

## 🎓 QUICK REFERENCE

### **Loyalty Configuration Constants:**
```java
// In LoyaltyService.java
membershipFee = 500.0;              // Rs. 500
minimumPointsBalance = 50;          // 50 points reserve
pointsToRupeeRate = 1.0;            // 1 point = Rs. 1
minimumBillForPoints = 500.0;       // Rs. 500 threshold
pointsEarningRate = 0.1;            // 10% of bill
```

### **Payment Configuration Constants:**
```java
// In PaymentService.java
minimumBillStorageValue = 100.0;    // Rs. 100 minimum to save
```

---

## 📚 FILE STRUCTURE SUMMARY

```
src/main/java/com/example/PharmacyManagement/

├── controller/
│   ├── LoyaltyController.java          [LOYALTY TEAM]  ✨ NEW
│   ├── PaymentController.java          [PAYMENT TEAM]
│   └── AdminController.java            [BOTH] (updated)
│
├── service/
│   ├── LoyaltyService.java             [LOYALTY TEAM]  ✨ NEW
│   ├── PaymentService.java             [PAYMENT TEAM] (refactored)
│   └── PatientService.java             [SHARED]
│
├── model/
│   ├── Patient.java                    [SHARED]
│   ├── Payment.java                    [PAYMENT TEAM]
│   ├── PointsTransaction.java          [LOYALTY TEAM]
│   └── MembershipTransaction.java      [LOYALTY TEAM]
│
├── repository/
│   ├── PatientRepository.java          [SHARED]
│   ├── PaymentRepository.java          [PAYMENT TEAM]
│   └── PointsTransactionRepository.java [LOYALTY TEAM]
│
└── strategy/
    ├── PaymentProcessor.java           [PAYMENT TEAM]
    ├── PaymentStrategy.java            [PAYMENT TEAM]
    ├── CashPaymentStrategy.java        [PAYMENT TEAM]
    ├── CardPaymentStrategy.java        [PAYMENT TEAM]
    └── PointsPaymentStrategy.java      [PAYMENT TEAM]
```

---

## ✅ MIGRATION COMPLETE

### **What Changed:**
1. ✅ Created **LoyaltyService.java** - All loyalty logic centralized
2. ✅ Created **LoyaltyController.java** - Admin loyalty endpoints
3. ✅ Refactored **PaymentService.java** - Delegates to LoyaltyService
4. ✅ Updated **AdminController.java** - Uses LoyaltyService

### **What Stayed the Same:**
- ✅ All existing functionality preserved
- ✅ Database schema unchanged
- ✅ API endpoints still work
- ✅ JSP views unchanged (loyalty-members.jsp, cashier-dashboard.jsp)

### **Benefits:**
- ✅ **Clear separation** of concerns
- ✅ **Independent development** - No merge conflicts
- ✅ **Easier testing** - Each team tests their module
- ✅ **Better maintainability** - Changes localized
- ✅ **Scalability** - Easy to add features per team

---

**Last Updated:** $(date)  
**Teams:** 2 (Loyalty Team, Payment Team)  
**Files Created:** 2  
**Files Modified:** 3  
**Lines of Code:** ~800 new, ~200 refactored  

---

🎉 **You're all set! Both teams can now work independently!**

