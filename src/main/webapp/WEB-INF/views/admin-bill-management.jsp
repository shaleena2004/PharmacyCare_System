<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bill Management – PharmaCare Admin</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary-500: #6366f1;
            --primary-600: #5b21b6;
            --primary-700: #4c1d95;
            --primary-50: #f0f9ff;
            --primary-100: #e0e7ff;

            --secondary-500: #10b981;
            --secondary-600: #059669;
            --secondary-700: #047857;
            --secondary-50: #ecfdf5;
            --secondary-100: #d1fae5;

            --gray-50: #f9fafb;
            --gray-100: #f3f4f6;
            --gray-200: #e5e7eb;
            --gray-300: #d1d5db;
            --gray-400: #9ca3af;
            --gray-500: #6b7280;
            --gray-600: #4b5563;
            --gray-700: #374151;
            --gray-800: #1f2937;
            --gray-900: #111827;

            --success-50: #f0fdf4;
            --success-500: #22c55e;
            --success-600: #16a34a;

            --warning-50: #fffbeb;
            --warning-500: #f59e0b;
            --warning-600: #d97706;

            --danger-50: #fef2f2;
            --danger-500: #ef4444;
            --danger-600: #dc2626;

            --info-50: #f0f9ff;
            --info-500: #06b6d4;
            --info-600: #0891b2;

            --shadow-sm: 0 1px 2px 0 rgb(0 0 0 / 0.05);
            --shadow-md: 0 4px 6px -1px rgb(0 0 0 / 0.1);
            --shadow-lg: 0 10px 15px -3px rgb(0 0 0 / 0.1);
            --shadow-xl: 0 20px 25px -5px rgb(0 0 0 / 0.1);

            --radius-sm: 6px;
            --radius-md: 8px;
            --radius-lg: 12px;
            --radius-xl: 16px;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', system-ui, -apple-system, sans-serif;
            background: var(--gray-50);
            color: var(--gray-900);
            line-height: 1.6;
        }

        /* Header */
        .header {
            background: linear-gradient(135deg, var(--primary-600) 0%, var(--primary-700) 100%);
            color: white;
            padding: 2rem 0;
            box-shadow: var(--shadow-lg);
        }

        .header-container {
            max-width: 1280px;
            margin: 0 auto;
            padding: 0 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .page-title {
            font-size: 2rem;
            font-weight: 800;
            margin-bottom: 0.5rem;
        }

        .page-subtitle {
            font-size: 1rem;
            opacity: 0.9;
        }

        .back-btn {
            background: rgba(255, 255, 255, 0.2);
            border: none;
            color: white;
            padding: 0.75rem 1.5rem;
            border-radius: var(--radius-lg);
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .back-btn:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: translateY(-2px);
        }

        /* Main Content */
        .main-container {
            max-width: 1280px;
            margin: 0 auto;
            padding: 2rem;
        }

        /* Stats Cards */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }

        .stat-card {
            background: white;
            border-radius: var(--radius-xl);
            padding: 2rem;
            box-shadow: var(--shadow-md);
            border: 1px solid var(--gray-200);
            position: relative;
            overflow: hidden;
        }

        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, var(--primary-500), var(--secondary-500));
        }

        .stat-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 1rem;
        }

        .stat-icon {
            width: 48px;
            height: 48px;
            border-radius: var(--radius-lg);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.25rem;
            color: white;
        }

        .stat-icon.bills { background: linear-gradient(135deg, var(--primary-500), var(--primary-600)); }
        .stat-icon.revenue { background: linear-gradient(135deg, var(--secondary-500), var(--secondary-600)); }

        .stat-number {
            font-size: 2rem;
            font-weight: 800;
            color: var(--gray-900);
            margin-bottom: 0.5rem;
        }

        .stat-label {
            font-size: 0.875rem;
            color: var(--gray-600);
            font-weight: 500;
        }

        /* Bills List */
        .bills-section {
            background: white;
            border-radius: var(--radius-xl);
            box-shadow: var(--shadow-md);
            border: 1px solid var(--gray-200);
            overflow: hidden;
        }

        .section-header {
            padding: 2rem 2rem 1rem;
            border-bottom: 1px solid var(--gray-200);
            background: var(--gray-50);
        }

        .section-title {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--gray-900);
            margin-bottom: 0.5rem;
        }

        .section-subtitle {
            color: var(--gray-600);
            font-size: 0.875rem;
        }

        .bills-list {
            max-height: 600px;
            overflow-y: auto;
        }

        .bill-item {
            padding: 1.5rem 2rem;
            border-bottom: 1px solid var(--gray-200);
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .bill-item:hover {
            background: var(--gray-50);
        }

        .bill-item:last-child {
            border-bottom: none;
        }

        .bill-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 1rem;
        }

        .bill-info h3 {
            font-size: 1.125rem;
            font-weight: 600;
            color: var(--gray-900);
            margin-bottom: 0.25rem;
        }

        .bill-meta {
            font-size: 0.875rem;
            color: var(--gray-600);
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .bill-amount {
            font-size: 1.25rem;
            font-weight: 700;
            color: var(--success-600);
        }

        .bill-actions {
            display: flex;
            gap: 0.75rem;
            margin-top: 1rem;
        }

        .btn {
            padding: 0.5rem 1rem;
            border-radius: var(--radius-md);
            border: none;
            font-weight: 600;
            font-size: 0.875rem;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .btn-primary {
            background: var(--primary-500);
            color: white;
        }

        .btn-primary:hover {
            background: var(--primary-600);
            transform: translateY(-1px);
        }

        .btn-danger {
            background: var(--danger-500);
            color: white;
        }

        .btn-danger:hover {
            background: var(--danger-600);
            transform: translateY(-1px);
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 4rem 2rem;
            color: var(--gray-500);
        }

        .empty-state-icon {
            width: 80px;
            height: 80px;
            background: var(--gray-100);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            margin: 0 auto 1.5rem;
            color: var(--gray-400);
        }

        .empty-state h3 {
            font-size: 1.25rem;
            font-weight: 600;
            color: var(--gray-700);
            margin-bottom: 0.5rem;
        }

        /* Alert Messages */
        .alert {
            padding: 1rem 1.5rem;
            border-radius: var(--radius-lg);
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
            font-weight: 500;
        }

        .alert.success {
            background: var(--success-50);
            border: 1px solid var(--success-200);
            color: var(--success-800);
        }

        .alert.error {
            background: var(--danger-50);
            border: 1px solid var(--danger-200);
            color: var(--danger-800);
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .header-container {
                flex-direction: column;
                gap: 1rem;
                text-align: center;
            }

            .main-container {
                padding: 1rem;
            }

            .stats-grid {
                grid-template-columns: 1fr;
            }

            .bill-header {
                flex-direction: column;
                gap: 1rem;
            }

            .bill-actions {
                flex-direction: column;
            }
        }

        /* Delete Confirmation Modal */
        .delete-modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            backdrop-filter: blur(4px);
            z-index: 9999;
        }
        .delete-modal.active {
            display: flex;
            align-items: center;
            justify-content: center;
            animation: fadeIn 0.3s ease;
        }
        .modal-content {
            background: white;
            border-radius: 20px;
            padding: 2.5rem;
            max-width: 480px;
            width: 90%;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
            animation: slideUp 0.3s ease;
        }
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        @keyframes slideUp {
            from { transform: translateY(30px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }
        .modal-icon {
            width: 64px;
            height: 64px;
            margin: 0 auto 1.5rem;
            background: linear-gradient(135deg, #fee2e2, #fecaca);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            color: #dc2626;
        }
        .modal-title {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--gray-900);
            margin-bottom: 0.75rem;
            text-align: center;
        }
        .modal-message {
            color: var(--gray-700);
            text-align: center;
            margin-bottom: 2rem;
            line-height: 1.6;
        }
        .modal-actions {
            display: flex;
            gap: 1rem;
        }
        .modal-btn {
            flex: 1;
            padding: 0.875rem 1.5rem;
            border: none;
            border-radius: 12px;
            font-weight: 600;
            font-size: 1rem;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .modal-btn-cancel {
            background: white;
            color: var(--gray-700);
            border: 2px solid var(--gray-300);
        }
        .modal-btn-cancel:hover {
            background: var(--gray-100);
        }
        .modal-btn-delete {
            background: linear-gradient(135deg, #ef4444, #dc2626);
            color: white;
            box-shadow: 0 4px 12px rgba(239, 68, 68, 0.3);
        }
        .modal-btn-delete:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(239, 68, 68, 0.4);
        }

        /* Success Modal */
        .success-modal .modal-icon {
            background: linear-gradient(135deg, #d1fae5, #a7f3d0);
            color: #059669;
        }
        .success-modal .modal-title {
            color: #065f46;
        }
        .modal-btn-ok {
            flex: 1;
            padding: 0.875rem 1.5rem;
            border: none;
            border-radius: 12px;
            font-weight: 600;
            font-size: 1rem;
            cursor: pointer;
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
            transition: all 0.3s ease;
        }
        .modal-btn-ok:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(16, 185, 129, 0.4);
        }
    </style>
</head>

<body>
    <!-- Header -->
    <header class="header">
        <div class="header-container">
            <div>
                <h1 class="page-title">
                    <i class="fas fa-receipt"></i>
                    Bill Management
                </h1>
                <p class="page-subtitle">View and manage all payment records</p>
            </div>
            <a href="${pageContext.request.contextPath}/admin/dashboard" class="back-btn">
                <i class="fas fa-arrow-left"></i>
                Back to Dashboard
            </a>
        </div>
    </header>

    <!-- Main Content -->
    <main class="main-container">
        <!-- Alert Messages -->
        <c:if test="${not empty success}">
            <div class="alert success">
                <i class="fas fa-check-circle"></i>
                <span>${success}</span>
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="alert error">
                <i class="fas fa-exclamation-circle"></i>
                <span>${error}</span>
            </div>
        </c:if>

        <!-- Stats Overview -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-icon bills">
                        <i class="fas fa-receipt"></i>
                    </div>
                </div>
                <div class="stat-number">${totalBills != null ? totalBills : 0}</div>
                <div class="stat-label">Total Bills</div>
            </div>

            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-icon revenue">
                        <i class="fas fa-rupee-sign"></i>
                    </div>
                </div>
                <div class="stat-number">Rs. ${totalRevenue != null ? String.format("%.2f", totalRevenue) : '0.00'}</div>
                <div class="stat-label">Total Revenue</div>
            </div>
        </div>

        <!-- Bills List -->
        <div class="bills-section">
            <div class="section-header">
                <h2 class="section-title">All Bills</h2>
                <p class="section-subtitle">View and manage payment records</p>
            </div>

            <div class="bills-list">
                <c:choose>
                    <c:when test="${not empty payments}">
                        <c:forEach items="${payments}" var="payment">
                            <div class="bill-item" data-payment-id="${payment.id}">
                                <div class="bill-header">
                                    <div class="bill-info">
                                        <h3>${payment.patient.name}</h3>
                                        <div class="bill-meta">
                                            <span><i class="fas fa-calendar"></i> ${payment.paymentDate != null ? payment.paymentDate : 'N/A'}</span>
                                            <span><i class="fas fa-credit-card"></i> ${payment.paymentMethod != null ? payment.paymentMethod : 'N/A'}</span>
                                            <span><i class="fas fa-info-circle"></i> ${payment.paymentStatus != null ? payment.paymentStatus : 'N/A'}</span>
                                        </div>
                                    </div>
                                    <div class="bill-amount">Rs. ${payment.total != null ? String.format("%.2f", payment.total) : '0.00'}</div>
                                </div>
                                <div class="bill-actions">
                                    <button class="btn btn-primary" onclick="viewBillDetails(${payment.id})">
                                        <i class="fas fa-eye"></i>
                                        View Details
                                    </button>
                                    <button class="btn btn-danger" onclick="deleteBill(${payment.id})">
                                        <i class="fas fa-trash"></i>
                                        Delete Bill
                                    </button>
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="empty-state">
                            <div class="empty-state-icon">
                                <i class="fas fa-receipt"></i>
                            </div>
                            <h3>No Bills Found</h3>
                            <p>There are no payment records to display</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </main>

    <!-- Bill Details Modal -->
    <div id="billModal" style="display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); z-index: 1000; align-items: center; justify-content: center;">
        <div style="background: white; border-radius: 12px; padding: 2rem; max-width: 600px; width: 90%; max-height: 80vh; overflow-y: auto;">
            <div id="billDetails"></div>
            <div style="margin-top: 1.5rem; text-align: right;">
                <button onclick="closeBillModal()" style="background: var(--gray-500); color: white; border: none; padding: 0.75rem 1.5rem; border-radius: 8px; cursor: pointer; margin-right: 0.5rem;">Close</button>
                <button onclick="printBill()" style="background: var(--primary-500); color: white; border: none; padding: 0.75rem 1.5rem; border-radius: 8px; cursor: pointer;">Print</button>
            </div>
        </div>
    </div>

    <script>
        // View bill details
        function viewBillDetails(paymentId) {
            fetch('${pageContext.request.contextPath}/admin/bills/details/' + paymentId)
                .then(response => response.json())
                .then(data => {
                    showBillModal(data);
                })
                .catch(error => {
                    console.error('Error loading bill details:', error);
                    alert('Error loading bill details: ' + error.message);
                });
        }

        function showBillModal(billData) {
            const billModal = document.getElementById('billModal');
            const billDetails = document.getElementById('billDetails');
            
            if (!billModal || !billDetails) return;

            const paymentDate = new Date(billData.paymentDate).toLocaleString();
            
            let billHtml = '<div class="printable-bill">' +
                '<div style="text-align: center; margin-bottom: 2rem; border-bottom: 2px solid var(--gray-200); padding-bottom: 1rem;">' +
                    '<h2 style="color: var(--primary-600); margin-bottom: 0.5rem;">PharmaCare</h2>' +
                    '<p style="color: var(--gray-600); margin: 0;">Receipt #' + billData.receiptId + '</p>' +
                '</div>' +
                '<div style="margin-bottom: 1.5rem;">' +
                    '<h3 style="color: var(--gray-900); margin-bottom: 1rem;">Bill Details</h3>' +
                    '<div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem; margin-bottom: 1rem;">' +
                        '<div><strong>Patient:</strong> ' + billData.patientName + '</div>' +
                        '<div><strong>Phone:</strong> ' + (billData.patientPhone || 'N/A') + '</div>' +
                        '<div><strong>Payment Method:</strong> ' + billData.paymentMethod + '</div>' +
                        '<div><strong>Date:</strong> ' + paymentDate + '</div>' +
                        '<div><strong>Status:</strong> ' + billData.paymentStatus + '</div>' +
                    '</div>' +
                '</div>' +
                '<div style="border-top: 1px solid var(--gray-200); padding-top: 1rem;">' +
                    '<div style="display: flex; justify-content: space-between; margin-bottom: 0.5rem;"><span>Original Total:</span><span>Rs. ' + billData.originalTotal.toFixed(2) + '</span></div>';
            
            if (billData.membershipFee > 0) {
                billHtml += '<div style="display: flex; justify-content: space-between; margin-bottom: 0.5rem;"><span>Membership Fee:</span><span>Rs. ' + billData.membershipFee.toFixed(2) + '</span></div>';
            }
            
            if (billData.pointsUsed > 0) {
                billHtml += '<div style="display: flex; justify-content: space-between; margin-bottom: 0.5rem;"><span>Points Used:</span><span>' + billData.pointsUsed + ' pts</span></div>' +
                           '<div style="display: flex; justify-content: space-between; margin-bottom: 0.5rem;"><span>Points Discount:</span><span>Rs. ' + billData.pointsDiscount.toFixed(2) + '</span></div>';
            }
            
            billHtml += '<div style="display: flex; justify-content: space-between; margin-bottom: 0.5rem;"><span>Points Earned:</span><span>' + billData.pointsEarned + ' pts</span></div>' +
                       '<div style="display: flex; justify-content: space-between; font-weight: bold; font-size: 1.125rem; border-top: 2px solid var(--primary-500); padding-top: 0.5rem; margin-top: 0.5rem;">' +
                           '<span>Total Amount:</span><span>Rs. ' + billData.total.toFixed(2) + '</span>' +
                       '</div>' +
                '</div>' +
            '</div>';
            
            billDetails.innerHTML = billHtml;
            billModal.style.display = 'flex';
        }

        function closeBillModal() {
            document.getElementById('billModal').style.display = 'none';
        }

        function printBill() {
            const billContent = document.querySelector('.printable-bill');
            if (billContent) {
                const printWindow = window.open('', '_blank');
                printWindow.document.write(`
                    <html>
                        <head>
                            <title>Bill Receipt</title>
                            <style>
                                body { font-family: Arial, sans-serif; margin: 20px; }
                                .printable-bill { max-width: 400px; margin: 0 auto; }
                            </style>
                        </head>
                        <body>
                            ${billContent.outerHTML}
                        </body>
                    </html>
                `);
                printWindow.document.close();
                printWindow.print();
            }
        }

        // Delete bill function
        let currentBillId = null;

        function deleteBill(paymentId) {
            currentBillId = paymentId;
            document.getElementById('deleteModal').classList.add('active');
            document.body.style.overflow = 'hidden';
        }

        function closeDeleteModal() {
            document.getElementById('deleteModal').classList.remove('active');
            document.body.style.overflow = 'auto';
            currentBillId = null;
        }

        function confirmDeleteBill() {
            if (!currentBillId) return;

            fetch('${pageContext.request.contextPath}/admin/bills/delete/' + currentBillId, {
                method: 'DELETE',
                headers: {
                    'Content-Type': 'application/json',
                }
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    closeDeleteModal();
                    // Remove the bill from the display
                    const billElement = document.querySelector(`[data-payment-id="${currentBillId}"]`);
                    if (billElement) {
                        billElement.style.opacity = '0';
                        billElement.style.transform = 'scale(0.95)';
                        billElement.style.transition = 'all 0.3s ease';
                        setTimeout(() => {
                            billElement.remove();
                            // Check if no bills left
                            const remainingBills = document.querySelectorAll('.bill-item');
                            if (remainingBills.length === 0) {
                                location.reload(); // Reload to show empty state
                            } else {
                                showSuccessModal('Bill deleted successfully');
                            }
                        }, 300);
                    } else {
                        showSuccessModal('Bill deleted successfully');
                    }
                } else {
                    alert('Failed to delete bill: ' + (data.message || 'Unknown error'));
                }
            })
            .catch(error => {
                console.error('Error deleting bill:', error);
                alert('Error deleting bill: ' + error.message);
            });
        }

        // Close modal when clicking outside
        document.getElementById('billModal').addEventListener('click', function(e) {
            if (e.target === this) {
                closeBillModal();
            }
        });

        // Close delete modal on outside click
        document.addEventListener('click', function(e) {
            if (e.target.classList.contains('delete-modal')) {
                closeDeleteModal();
            }
        });

        // Close delete modal on ESC key
        document.addEventListener('keydown', function(e) {
            if (e.key === 'Escape') {
                closeDeleteModal();
            }
        });

        // Success modal functions
        function showSuccessModal(message) {
            document.getElementById('successModalMessage').textContent = message;
            document.getElementById('successModal').classList.add('active');
            document.body.style.overflow = 'hidden';
        }

        function closeSuccessModal() {
            document.getElementById('successModal').classList.remove('active');
            document.body.style.overflow = 'auto';
        }
    </script>

    <!-- Success Modal -->
    <div id="successModal" class="delete-modal success-modal">
        <div class="modal-content">
            <div class="modal-icon">
                <i class="fas fa-check-circle"></i>
            </div>
            <h2 class="modal-title">Success!</h2>
            <p class="modal-message" id="successModalMessage"></p>
            <div class="modal-actions">
                <button type="button" class="modal-btn-ok" onclick="closeSuccessModal()">
                    <i class="fas fa-check"></i> OK
                </button>
            </div>
        </div>
    </div>

    <!-- Delete Confirmation Modal -->
    <div id="deleteModal" class="delete-modal">
        <div class="modal-content">
            <div class="modal-icon">
                <i class="fas fa-exclamation-triangle"></i>
            </div>
            <h2 class="modal-title">Delete Bill?</h2>
            <p class="modal-message">
                Are you sure you want to delete this bill? This will permanently remove all records of this transaction.
                <br><br>
                <span style="color: #dc2626; font-weight: 600;">This action cannot be undone!</span>
            </p>
            <div class="modal-actions">
                <button type="button" class="modal-btn modal-btn-cancel" onclick="closeDeleteModal()">
                    <i class="fas fa-times"></i> Cancel
                </button>
                <button type="button" class="modal-btn modal-btn-delete" onclick="confirmDeleteBill()">
                    <i class="fas fa-trash"></i> Delete Bill
                </button>
            </div>
        </div>
    </div>
</body>
</html>
